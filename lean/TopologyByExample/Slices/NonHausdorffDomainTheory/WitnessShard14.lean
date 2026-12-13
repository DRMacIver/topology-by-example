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
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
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
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp2 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp12 := (TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp13 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp14 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp15 := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp17 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp31 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp35 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp36 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp39 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp42 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp45 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp46 := (TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp47 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp49 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp50 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp52 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp53 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp54 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp55 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp60 := (Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp61 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp63 := (Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp64 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp68 := (Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp69 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp70 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp71 := (Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp72 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp73 := (Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp74 := (Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp75 := (Circle × Circle) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp76 := (Circle × Circle) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp77 := (TopologyByExample.Tangora) × (Prop)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.Telophase := by
  have h3 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h5 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty (sp48) := by
  have h4 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h4
  have h6 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h6
  have h2 : Nonempty (sp48) := inferInstance
  exact h2
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h7 : Nonempty (sp48) := condition2
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact4 : ¬(T2Space (sp29)) :=
  have _h10 : Nonempty (sp48) := condition2
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic18 _ _ Shared03.fact175 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic18 _ _ Shared03.fact163 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic18 _ _ Shared03.fact106 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic18 _ _ Shared03.fact156 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic18 _ _ Shared03.fact110 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic18 _ _ Shared03.fact113 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact11 : LocallyCompactSpace (sp48) :=
  propLogic43 _ _ _ Shared03.fact126 Shared03.fact129 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : LocallyCompactSpace (sp29) :=
  propLogic16 _ _ fact11 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact13 : ¬(PrespectralSpace (sp29)) :=
  propLogic18 _ _ Shared03.fact124 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact14 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic18 _ _ Shared03.fact116 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact15 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic18 _ _ Shared03.fact153 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact16 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h35 : Nonempty (sp48) := condition2
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact17 : ¬(Finite (sp29)) :=
  propLogic18 _ _ Shared03.fact146 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact18 : ¬(FirstCountableTopology (sp29)) :=
  propLogic18 _ _ Shared03.fact148 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact19 : ¬(SecondCountableTopology (sp29)) :=
  propLogic18 _ _ Shared03.fact159 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact20 : ¬(BaireSpace (sp48)) :=
  have _h45 : Nonempty TopologyByExample.Telophase := condition0
  have _h46 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic97 _ _ _ _ _ _ _ Shared03.fact702 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : ¬(BaireSpace (sp29)) :=
  propLogic18 _ _ fact20 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact22 : T1Space (sp48) :=
  propLogic43 _ _ _ Shared03.fact139 Shared03.fact141 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h52 : Nonempty TopologyByExample.Telophase := condition0
  have _h53 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic96 _ _ _ Shared02.fact1552 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact24 : ¬(T2Space (sp48)) :=
  have _h56 : Nonempty TopologyByExample.Telophase := condition0
  have _h57 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic44 _ _ _ Shared01.fact917 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h60 : Nonempty TopologyByExample.Telophase := condition0
  have _h61 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1
  propLogic44 _ _ _ Shared01.fact923 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact26 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
private theorem fact27 : T2Space TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact28 : T1Space TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact27 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact29 : TopologyByExample.TDSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact30 : TopologyByExample.TDSpace (sp26) :=
  propLogic52 _ _ _ fact29 Shared02.fact1041 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(T1Space (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1044 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1033 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(T2Space (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1046 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1028 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1047 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1039 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1016 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1037 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1017 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1019 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
private theorem fact42 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic33 _ _ _ fact27 fact41 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ThomasPlank)))
private theorem fact43 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic33 _ _ _ fact42 fact41 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact44 : TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact43 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact45 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic52 _ _ _ fact44 Shared02.fact1025 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
private theorem fact47 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact48 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact49 : ¬(CompactSpace (sp26)) :=
  propLogic49 _ _ _ fact48 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : LocallyCompactSpace (sp26) :=
  propLogic52 _ _ _ fact43 Shared02.fact1034 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : TotallyDisconnectedSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ThomasPlank)))
private theorem fact52 : ZeroDimensionalSpace TopologyByExample.ThomasPlank :=
  propLogic142 _ _ _ _ fact27 fact51 fact41 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact53 : PrespectralSpace TopologyByExample.ThomasPlank :=
  propLogic43 _ _ _ fact52 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact54 : PrespectralSpace (sp26) :=
  propLogic52 _ _ _ fact53 Shared02.fact1024 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact55 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1036 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact57 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1048 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(Finite (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1030 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : ¬(Countable (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1027 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
private theorem fact61 : ¬(FirstCountableTopology (sp26)) :=
  propLogic49 _ _ _ fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(SecondCountableTopology TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact63 : ¬(SecondCountableTopology (sp26)) :=
  propLogic49 _ _ _ fact62 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(BaireSpace (sp26)) :=
  propLogic51 _ _ _ Shared02.fact1018 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.scatteredSpace
private theorem fact66 : T0Space TopologyByExample.ThomasPlank :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact67 : T0Space (sp26) :=
  propLogic52 _ _ _ fact66 Shared02.fact1042 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1259 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact69 : ¬(T1Space (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1261 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact70 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1253 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact71 : ¬(T2Space (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1263 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact72 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1248 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact73 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1264 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact74 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1258 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact75 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1236 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact76 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1256 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact77 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1239 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1241 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared02.fact1246 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : CompactSpace (sp41) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared02.fact1244 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : LocallyCompactSpace (Circle × Circle) :=
  propLogic107 _ _ Shared03.fact1860 Shared03.fact1860 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact82 : LocallyCompactSpace (sp41) :=
  propLogic55 _ _ _ fact81 Shared02.fact1254 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty Circle := by
  have h169 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h169
private theorem fact84 : ¬(PrespectralSpace (Circle × Circle)) :=
  have _h170 : Nonempty Circle := condition83
  have _h171 : Nonempty Circle := condition83
  propLogic108 _ _ Shared00.fact205 («conditional_rule.product-compact-open-basis» (X := (Circle)) (Y := (Circle)))
private theorem fact85 : ¬(PrespectralSpace (sp41)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact86 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared02.fact1243 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact87 : ¬(TopologicalSpace.NoetherianSpace (Circle × Circle)) :=
  have _h178 : Nonempty Circle := condition83
  have _h179 : Nonempty Circle := condition83
  propLogic108 _ _ Shared00.fact223 («conditional_rule.product-noetherian» (X := (Circle)) (Y := (Circle)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1267 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact90 : ¬(Finite (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1250 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact91 : ¬(Countable (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1247 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact92 : ¬(FirstCountableTopology (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1251 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact93 : ¬(SecondCountableTopology (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1257 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact94 : ¬(BaireSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact1240 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : T0Space (sp41) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared02.fact1260 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact96 : TopologyByExample.TDSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1880 Shared03.fact389 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact97 : ¬(T1Space (sp50)) :=
  propLogic44 _ _ _ Shared02.fact1902 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact1107 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact99 : ¬(T2Space (sp50)) :=
  propLogic44 _ _ _ Shared00.fact1120 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact100 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic44 _ _ _ Shared03.fact363 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic44 _ _ _ Shared03.fact398 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic44 _ _ _ Shared03.fact386 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic44 _ _ _ Shared03.fact327 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic44 _ _ _ Shared03.fact380 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic44 _ _ _ Shared03.fact336 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic44 _ _ _ Shared03.fact340 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared03.fact355 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : CompactSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared03.fact346 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : LocallyCompactSpace (sp50) :=
  propLogic55 _ _ _ fact81 Shared00.fact1108 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(PrespectralSpace (sp50)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared00.fact1089 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact1124 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(Finite (sp50)) :=
  propLogic44 _ _ _ Shared03.fact368 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(Countable (sp50)) :=
  propLogic44 _ _ _ Shared03.fact360 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(FirstCountableTopology (sp50)) :=
  propLogic44 _ _ _ Shared03.fact371 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(SecondCountableTopology (sp50)) :=
  propLogic44 _ _ _ Shared03.fact383 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(BaireSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact1085 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : T0Space (sp50) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared03.fact393 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact1847 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact121 : ¬(T1Space (sp49)) :=
  propLogic44 _ _ _ Shared03.fact1852 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact122 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1221 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact123 : ¬(T2Space (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1232 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact124 : TopologyByExample.DSpace (sp49) :=
  propLogic55 _ _ _ Shared02.fact1939 Shared03.fact1845 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact125 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1233 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact126 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1226 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact127 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1197 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact128 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1223 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact129 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1198 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1200 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact131 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared03.fact1840 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact132 : CompactSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared03.fact1838 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact133 : LocallyCompactSpace (sp49) :=
  propLogic55 _ _ _ fact81 Shared02.fact1222 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact134 : ¬(PrespectralSpace (sp49)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact135 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared02.fact1203 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact136 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1234 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : ¬(Finite (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1218 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(Countable (sp49)) :=
  propLogic44 _ _ _ Shared03.fact1843 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(FirstCountableTopology (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1220 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(SecondCountableTopology (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1225 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(BaireSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1199 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : T0Space (sp49) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared03.fact1849 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : TopologyByExample.TDSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1880 Shared03.fact166 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : T1Space (sp63) :=
  propLogic87 _ _ _ Shared02.fact1956 Shared03.fact141 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic53 _ _ _ Shared02.fact1552 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(T2Space (sp63)) :=
  propLogic53 _ _ _ Shared01.fact917 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : TopologyByExample.DSpace (sp63) :=
  propLogic87 _ _ _ Shared02.fact1939 Shared03.fact142 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact161 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact162 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic53 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact155 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact109 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact108 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact130 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : CompactSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared03.fact120 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : LocallyCompactSpace (sp63) :=
  propLogic87 _ _ _ fact81 Shared03.fact129 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : ¬(PrespectralSpace (sp63)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared03.fact705 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic53 _ _ _ Shared01.fact923 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact162 : ¬(Finite (sp63)) :=
  propLogic53 _ _ _ Shared03.fact145 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(Countable (sp63)) :=
  propLogic50 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact164 : ¬(FirstCountableTopology (sp63)) :=
  propLogic53 _ _ _ Shared03.fact102 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(SecondCountableTopology (sp63)) :=
  propLogic53 _ _ _ Shared03.fact158 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact166 : ¬(BaireSpace (sp63)) :=
  propLogic53 _ _ _ Shared03.fact702 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : T0Space (sp63) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact170 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact168 : TopologyByExample.TDSpace (sp55) :=
  propLogic43 _ _ _ Shared00.fact1962 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition169 : Nonempty TopologyByExample.Tangora := by
  have h343 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h345 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h345
private theorem fact171 : ¬(T1Space (sp55)) :=
  have _h344 : Nonempty TopologyByExample.Tangora := condition169
  have _h346 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact635 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact172 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h349 : Nonempty TopologyByExample.Tangora := condition169
  have _h350 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic96 _ _ _ Shared03.fact627 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact173 : ¬(T2Space (sp55)) :=
  have _h353 : Nonempty TopologyByExample.Tangora := condition169
  have _h354 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact636 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact174 : TopologyByExample.DSpace (sp55) :=
  propLogic43 _ _ _ Shared00.fact1992 Shared03.fact624 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact175 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic43 _ _ _ Shared00.fact2001 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact176 : TopologyByExample.SoberSpace (sp55) :=
  propLogic43 _ _ _ Shared00.fact1986 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact177 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h363 : Nonempty TopologyByExample.Tangora := condition169
  have _h364 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ Shared00.fact1959 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact178 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h367 : Nonempty TopologyByExample.Tangora := condition169
  have _h368 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic45 _ _ _ _ _ Shared00.fact1998 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h371 : Nonempty TopologyByExample.Tangora := condition169
  have _h372 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ Shared00.fact1964 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact180 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h375 : Nonempty TopologyByExample.Tangora := condition169
  have _h376 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ Shared00.fact1963 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact181 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h379 : Nonempty TopologyByExample.Tangora := condition169
  have _h380 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ Shared00.fact1989 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact182 : ¬(CompactSpace (sp55)) :=
  have _h383 : Nonempty TopologyByExample.Tangora := condition169
  have _h384 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ Shared00.fact1979 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact183 : ¬(LocallyCompactSpace (sp55)) :=
  have _h387 : Nonempty TopologyByExample.Tangora := condition169
  have _h388 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic122 _ _ _ Shared00.fact1988 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact184 : ¬(PrespectralSpace (sp55)) :=
  have _h391 : Nonempty TopologyByExample.Tangora := condition169
  have _h392 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ Shared00.fact1984 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact185 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h395 : Nonempty TopologyByExample.Tangora := condition169
  have _h396 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic95 _ _ _ _ _ Shared03.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact186 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h399 : Nonempty TopologyByExample.Tangora := condition169
  have _h400 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact628 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact187 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h403 : Nonempty TopologyByExample.Tangora := condition169
  have _h404 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact638 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact188 : ¬(Finite (sp55)) :=
  have _h407 : Nonempty TopologyByExample.Tangora := condition169
  have _h408 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact625 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact189 : ¬(Countable (sp55)) :=
  have _h411 : Nonempty TopologyByExample.Tangora := condition169
  have _h412 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ Shared00.fact1990 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact190 : FirstCountableTopology (sp55) :=
  propLogic43 _ _ _ Shared00.fact1995 Shared03.fact626 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact191 : ¬(SecondCountableTopology (sp55)) :=
  have _h417 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic12 _ _ Shared00.fact1999 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact192 : ¬(BaireSpace (sp55)) :=
  have _h420 : Nonempty TopologyByExample.Tangora := condition169
  have _h421 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic121 _ _ _ _ _ _ _ Shared00.fact1967 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact193 : T0Space (sp55) :=
  propLogic43 _ _ _ Shared00.fact2000 Shared03.fact632 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact194 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic44 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(T2Space (sp15)) :=
  propLogic44 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic44 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic44 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic44 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic44 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic44 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic44 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty (WithDiscreteTopology ℝ) := by
  have h445 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h445
  have h446 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h445
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h446
  have h444 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h445
    let h_infinite := h446
    exact (inferInstance))
  exact h444
private theorem fact203 : ¬(CompactSpace (sp72)) :=
  have _h443 : Nonempty TopologyByExample.Telophase := condition0
  have _h447 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic53 _ _ _ Shared03.fact1345 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact204 : ¬(CompactSpace (sp15)) :=
  propLogic41 _ _ _ fact203 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : LocallyCompactSpace (sp72) :=
  propLogic33 _ _ _ Shared03.fact126 Shared03.fact1351 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact206 : LocallyCompactSpace (sp15) :=
  propLogic55 _ _ _ fact205 Shared01.fact1062 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(PrespectralSpace (sp72)) :=
  have _h456 : Nonempty TopologyByExample.Telophase := condition0
  have _h457 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic50 _ _ _ Shared03.fact123 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact208 : ¬(PrespectralSpace (sp15)) :=
  propLogic41 _ _ _ fact207 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  have _h462 : Nonempty TopologyByExample.Telophase := condition0
  have _h463 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic98 _ _ _ _ _ Shared03.fact115 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact210 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic41 _ _ _ fact209 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  have _h468 : Nonempty TopologyByExample.Telophase := condition0
  have _h469 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic53 _ _ _ Shared03.fact1367 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact212 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic41 _ _ _ fact211 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic44 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : ¬(Finite (sp15)) :=
  propLogic44 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(BaireSpace (sp15)) :=
  propLogic44 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact1761 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact217 : ¬(T1Space (sp9)) :=
  propLogic41 _ _ _ Shared02.fact1337 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact218 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact1292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact219 : ¬(T2Space (sp9)) :=
  propLogic41 _ _ _ Shared01.fact1297 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact220 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic41 _ _ _ Shared03.fact1729 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact221 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact1732 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact222 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact223 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic44 _ _ _ fact222 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact224 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact1414 Shared00.fact1283 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact225 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact803 fact224 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact226 : ¬(CompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact1738 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact227 : LocallyCompactSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact1413 Shared00.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact228 : LocallyCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact802 fact227 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact229 : ¬(PrespectralSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact1731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact230 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact1298 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact232 : ¬(Finite (sp9)) :=
  propLogic41 _ _ _ Shared01.fact1291 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact233 : ¬(Countable (sp9)) :=
  propLogic41 _ _ _ Shared03.fact1728 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact234 : ¬(BaireSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact235 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic18 _ _ fact216 («conditional_rule.open-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition236 : Nonempty TopologyByExample.RealScottSpace := by
  have h520 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition237 : Nonempty (sp9) := by
  have h521 : Nonempty TopologyByExample.RealScottSpace := condition236
  let : Nonempty TopologyByExample.RealScottSpace := h521
  have h519 : Nonempty (sp9) := inferInstance
  exact h519
private theorem fact238 : ¬(T1Space (sp1)) :=
  have _h522 : Nonempty (sp9) := condition237
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp9)))
private theorem fact239 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h525 : Nonempty (sp9) := condition237
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp9)))
private theorem fact240 : ¬(T2Space (sp1)) :=
  have _h528 : Nonempty (sp9) := condition237
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp9)))
private theorem fact241 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic18 _ _ fact220 («conditional_rule.open-extension-alexandrov» (X := (sp9)))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic18 _ _ fact221 («conditional_rule.open-extension-b-space» (X := (sp9)))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic18 _ _ fact223 («conditional_rule.open-extension-c-space» (X := (sp9)))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic16 _ _ fact225 («conditional_rule.open-extension-core-compact» (X := (sp9)))
private theorem fact245 : LocallyCompactSpace (sp1) :=
  propLogic16 _ _ fact228 («conditional_rule.open-extension-locally-compact» (X := (sp9)))
private theorem fact246 : ¬(PrespectralSpace (sp1)) :=
  propLogic18 _ _ fact229 («conditional_rule.open-extension-compact-open-basis» (X := (sp9)))
private theorem fact247 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic18 _ _ fact230 («conditional_rule.open-extension-noetherian» (X := (sp9)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h545 : Nonempty (sp9) := condition237
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact249 : ¬(Finite (sp1)) :=
  propLogic18 _ _ fact232 («conditional_rule.open-extension-finite» (X := (sp9)))
private theorem fact250 : ¬(Countable (sp1)) :=
  propLogic18 _ _ fact233 («conditional_rule.open-extension-countable» (X := (sp9)))
private theorem fact251 : ¬(BaireSpace (sp1)) :=
  propLogic18 _ _ fact234 («conditional_rule.open-extension-baire» (X := (sp9)))
private theorem fact252 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1401 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact253 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic44 _ _ _ fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact254 : ¬(T1Space (sp11)) :=
  propLogic41 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact255 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact256 : ¬(T2Space (sp11)) :=
  propLogic41 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact257 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact258 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact260 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact261 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic44 _ _ _ fact260 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact262 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact607 Shared03.fact1776 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact264 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic44 _ _ _ fact263 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact265 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic44 _ _ _ fact222 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact266 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact51 fact224 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact267 : ¬(CompactSpace (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1279 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact268 : ¬(CompactSpace (sp11)) :=
  propLogic44 _ _ _ fact267 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact269 : LocallyCompactSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact50 fact227 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact270 : PrespectralSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact1412 Shared00.fact1281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact271 : PrespectralSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact604 fact270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact272 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic44 _ _ _ Shared03.fact1769 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1295 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact274 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic44 _ _ _ fact273 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact276 : ¬(Finite (sp11)) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact277 : ¬(Countable (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1285 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact278 : ¬(Countable (sp11)) :=
  propLogic44 _ _ _ fact277 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact279 : FirstCountableTopology (sp11) :=
  propLogic55 _ _ _ Shared03.fact68 Shared03.fact1773 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact280 : ¬(SecondCountableTopology (sp11)) :=
  propLogic44 _ _ _ Shared03.fact1779 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact281 : ¬(BaireSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact282 : T0Space (sp11) :=
  propLogic55 _ _ _ Shared03.fact89 Shared03.fact1783 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact283 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic50 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact284 : ¬(T1Space (sp64)) :=
  propLogic50 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact285 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic50 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact286 : ¬(T2Space (sp64)) :=
  propLogic50 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact287 : TopologyByExample.DSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact207 Shared00.fact1992 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact288 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact797 Shared00.fact2001 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact289 : TopologyByExample.SoberSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact796 Shared00.fact1986 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact290 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic50 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1998 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1964 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact293 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1963 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact294 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1989 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact295 : ¬(CompactSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1979 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact296 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1988 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact297 : ¬(PrespectralSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1984 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact298 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact766 Shared00.fact1976 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact299 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1997 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact300 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic50 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact301 : ¬(Finite (sp64)) :=
  propLogic50 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact302 : ¬(Countable (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1990 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact303 : FirstCountableTopology (sp64) :=
  propLogic87 _ _ _ Shared03.fact217 Shared00.fact1995 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact304 : ¬(SecondCountableTopology (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1999 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact305 : ¬(BaireSpace (sp64)) :=
  propLogic53 _ _ _ Shared00.fact1967 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact306 : T0Space (sp64) :=
  propLogic87 _ _ _ Shared03.fact242 Shared00.fact2000 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact307 : TopologyByExample.TDSpace (sp77) :=
  propLogic43 _ _ _ Shared00.fact1962 Shared02.fact1429 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition308 : Nonempty Prop := by
  have h667 : Nonempty Prop := inferInstance
  exact h667
private theorem fact309 : ¬(T1Space (sp77)) :=
  have _h666 : Nonempty TopologyByExample.Tangora := condition169
  have _h668 : Nonempty Prop := condition308
  propLogic44 _ _ _ Shared02.fact1426 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact310 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h671 : Nonempty TopologyByExample.Tangora := condition169
  have _h672 : Nonempty Prop := condition308
  propLogic96 _ _ _ Shared02.fact1428 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact311 : ¬(T2Space (sp77)) :=
  have _h675 : Nonempty TopologyByExample.Tangora := condition169
  have _h676 : Nonempty Prop := condition308
  propLogic44 _ _ _ Shared02.fact1430 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact312 : TopologyByExample.DSpace (sp77) :=
  propLogic43 _ _ _ Shared00.fact1992 Shared02.fact1423 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact313 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic43 _ _ _ Shared00.fact2001 Shared02.fact1422 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact314 : TopologyByExample.SoberSpace (sp77) :=
  propLogic43 _ _ _ Shared00.fact1986 Shared02.fact1421 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact315 : ¬(AlexandrovDiscrete (sp77)) :=
  have _h685 : Nonempty TopologyByExample.Tangora := condition169
  have _h686 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1959 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  have _h689 : Nonempty TopologyByExample.Tangora := condition169
  have _h690 : Nonempty Prop := condition308
  propLogic45 _ _ _ _ _ Shared00.fact1998 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact317 : ¬(TopologyByExample.BSpace (sp77)) :=
  have _h693 : Nonempty TopologyByExample.Tangora := condition169
  have _h694 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1964 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact318 : ¬(TopologyByExample.CSpace (sp77)) :=
  have _h697 : Nonempty TopologyByExample.Tangora := condition169
  have _h698 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1963 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact319 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  have _h701 : Nonempty TopologyByExample.Tangora := condition169
  have _h702 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1989 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact320 : ¬(CompactSpace (sp77)) :=
  have _h705 : Nonempty TopologyByExample.Tangora := condition169
  have _h706 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1979 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact321 : ¬(LocallyCompactSpace (sp77)) :=
  have _h709 : Nonempty TopologyByExample.Tangora := condition169
  have _h710 : Nonempty Prop := condition308
  propLogic122 _ _ _ Shared00.fact1988 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact322 : ¬(PrespectralSpace (sp77)) :=
  have _h713 : Nonempty TopologyByExample.Tangora := condition169
  have _h714 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1984 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact323 : TopologyByExample.CoherentSpace (sp77) :=
  have _h717 : Nonempty TopologyByExample.Tangora := condition169
  have _h718 : Nonempty Prop := condition308
  propLogic152 _ _ _ _ _ Shared00.fact1976 Shared02.fact1414 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  have _h721 : Nonempty TopologyByExample.Tangora := condition169
  have _h722 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1997 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h725 : Nonempty TopologyByExample.Tangora := condition169
  have _h726 : Nonempty Prop := condition308
  propLogic44 _ _ _ Shared02.fact1432 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact326 : ¬(Finite (sp77)) :=
  have _h729 : Nonempty TopologyByExample.Tangora := condition169
  have _h730 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1994 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact327 : ¬(Countable (sp77)) :=
  have _h733 : Nonempty TopologyByExample.Tangora := condition169
  have _h734 : Nonempty Prop := condition308
  propLogic41 _ _ _ Shared00.fact1990 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact328 : FirstCountableTopology (sp77) :=
  propLogic43 _ _ _ Shared00.fact1995 Shared02.fact1425 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact329 : ¬(SecondCountableTopology (sp77)) :=
  have _h739 : Nonempty Prop := condition308
  propLogic12 _ _ Shared00.fact1999 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact330 : ¬(BaireSpace (sp77)) :=
  have _h742 : Nonempty TopologyByExample.Tangora := condition169
  have _h743 : Nonempty Prop := condition308
  propLogic121 _ _ _ _ _ _ _ Shared00.fact1967 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact331 : T0Space (sp77) :=
  propLogic43 _ _ _ Shared00.fact2000 Shared02.fact1420 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact332 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic18 _ _ fact283 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition333 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h751 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty (sp64) := by
  have h752 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  let : Nonempty TopologyByExample.NatTopScottSpace := h752
  have h750 : Nonempty (sp64) := inferInstance
  exact h750
private theorem fact335 : ¬(T1Space (sp37)) :=
  have _h753 : Nonempty (sp64) := condition334
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact336 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h756 : Nonempty (sp64) := condition334
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact337 : ¬(T2Space (sp37)) :=
  have _h759 : Nonempty (sp64) := condition334
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact338 : TopologyByExample.DSpace (sp37) :=
  propLogic16 _ _ fact287 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact339 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic16 _ _ fact288 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact340 : TopologyByExample.SoberSpace (sp37) :=
  propLogic16 _ _ fact289 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact341 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic18 _ _ fact290 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact342 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic18 _ _ fact291 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact343 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic18 _ _ fact292 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact344 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic18 _ _ fact293 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact345 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic18 _ _ fact294 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact346 : CompactSpace (sp37) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact347 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic18 _ _ fact296 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact348 : ¬(PrespectralSpace (sp37)) :=
  propLogic18 _ _ fact297 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact349 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic16 _ _ fact298 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact350 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic18 _ _ fact299 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h788 : Nonempty (sp64) := condition334
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact352 : ¬(Finite (sp37)) :=
  propLogic18 _ _ fact301 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact353 : ¬(Countable (sp37)) :=
  propLogic18 _ _ fact302 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact354 : FirstCountableTopology (sp37) :=
  propLogic16 _ _ fact303 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact355 : ¬(SecondCountableTopology (sp37)) :=
  propLogic18 _ _ fact304 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact356 : ¬(BaireSpace (sp37)) :=
  propLogic18 _ _ fact305 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact357 : T0Space (sp37) :=
  propLogic16 _ _ fact306 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact358 : TopologyByExample.TDSpace (sp33) :=
  propLogic55 _ _ _ Shared03.fact1880 Shared01.fact988 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : ¬(T1Space (sp33)) :=
  propLogic44 _ _ _ Shared01.fact991 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact980 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact361 : ¬(T2Space (sp33)) :=
  propLogic44 _ _ _ Shared01.fact993 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact971 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact994 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact986 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact365 : ¬(AlexandrovDiscrete (Circle × Circle)) :=
  have _h818 : Nonempty Circle := condition83
  have _h819 : Nonempty Circle := condition83
  propLogic108 _ _ Shared00.fact201 («conditional_rule.product-alexandrov» (X := (Circle)) (Y := (Circle)))
private theorem fact366 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic41 _ _ _ fact365 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact982 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(TopologyByExample.BSpace (Circle × Circle)) :=
  have _h826 : Nonempty Circle := condition83
  have _h827 : Nonempty Circle := condition83
  propLogic108 _ _ Shared00.fact206 («conditional_rule.product-b-space» (X := (Circle)) (Y := (Circle)))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic41 _ _ _ fact368 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(TopologyByExample.CSpace (Circle × Circle)) :=
  have _h832 : Nonempty Circle := condition83
  have _h833 : Nonempty Circle := condition83
  propLogic108 _ _ Shared00.fact211 («conditional_rule.product-c-space» (X := (Circle)) (Y := (Circle)))
private theorem fact371 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic41 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared01.fact966 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : CompactSpace (sp33) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared01.fact961 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : LocallyCompactSpace (sp33) :=
  propLogic55 _ _ _ fact81 Shared01.fact981 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(PrespectralSpace (sp33)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared01.fact959 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact999 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(Finite (sp33)) :=
  propLogic44 _ _ _ Shared01.fact974 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(Countable (sp33)) :=
  propLogic44 _ _ _ Shared01.fact969 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : FirstCountableTopology (sp33) :=
  propLogic55 _ _ _ Shared03.fact1875 Shared01.fact976 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(SecondCountableTopology (sp33)) :=
  propLogic44 _ _ _ Shared01.fact984 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(BaireSpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact953 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : T0Space (sp33) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared01.fact989 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact902 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact386 : ¬(T1Space (sp53)) :=
  propLogic50 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact387 : ¬(T1Space (sp36)) :=
  propLogic51 _ _ _ fact386 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact388 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic50 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic51 _ _ _ fact388 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact390 : ¬(T2Space (sp53)) :=
  propLogic50 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact391 : ¬(T2Space (sp36)) :=
  propLogic51 _ _ _ fact390 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact392 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact858 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact393 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact914 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact394 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact899 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact395 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic51 _ _ _ Shared02.fact815 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact396 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact1378 Shared02.fact889 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact397 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact820 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact398 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact827 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact399 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact1352 Shared02.fact848 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact400 : ¬(CompactSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1345 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact401 : LocallyCompactSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact1351 Shared02.fact877 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact402 : PrespectralSpace (sp36) :=
  propLogic52 _ _ _ Shared01.fact555 Shared01.fact1599 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact403 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact1795 Shared02.fact835 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact404 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1367 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact405 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic50 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic51 _ _ _ fact405 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact407 : ¬(Finite (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1344 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact408 : ¬(Countable (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1357 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact409 : FirstCountableTopology (sp36) :=
  propLogic52 _ _ _ Shared03.fact1418 Shared02.fact871 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact410 : ¬(SecondCountableTopology (sp36)) :=
  propLogic49 _ _ _ Shared03.fact1382 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact411 : ¬(BaireSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact824 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact412 : T0Space (sp36) :=
  propLogic52 _ _ _ Shared03.fact1388 Shared02.fact908 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact413 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1761 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact414 : ¬(T1Space (sp19)) :=
  propLogic49 _ _ _ Shared02.fact1337 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact416 : ¬(T2Space (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1297 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact417 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1729 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact418 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1732 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact419 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic53 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact420 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic51 _ _ _ fact419 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact421 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact273 Shared03.fact1414 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact422 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact803 fact421 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact423 : ¬(CompactSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1738 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact424 : LocallyCompactSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact272 Shared03.fact1413 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact425 : LocallyCompactSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact802 fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact426 : ¬(PrespectralSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1298 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact429 : ¬(Finite (sp19)) :=
  propLogic49 _ _ _ Shared01.fact1291 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact430 : ¬(Countable (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1728 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact431 : ¬(BaireSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact432 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic51 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(T2Space (sp39)) :=
  propLogic51 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : LocallyCompactSpace (sp39) :=
  propLogic52 _ _ _ Shared03.fact126 Shared01.fact1062 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic51 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(BaireSpace (sp39)) :=
  propLogic51 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : TopologyByExample.TDSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact1880 Shared03.fact1045 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact438 : ¬(T1Space (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1047 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact440 : ¬(T2Space (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1049 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact441 : TopologyByExample.DSpace (sp40) :=
  propLogic55 _ _ _ Shared02.fact1939 Shared03.fact1029 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact442 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1050 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact443 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1043 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact444 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1014 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact445 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1041 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact446 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1017 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact447 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1023 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact448 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared03.fact1027 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact449 : CompactSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared03.fact1026 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact450 : LocallyCompactSpace (sp40) :=
  propLogic55 _ _ _ fact81 Shared03.fact1038 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact451 : ¬(PrespectralSpace (sp40)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact452 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1024 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1039 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1053 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact455 : ¬(Finite (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1033 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact456 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact457 : FirstCountableTopology (sp40) :=
  propLogic55 _ _ _ Shared03.fact1875 Shared03.fact1034 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact458 : SecondCountableTopology (Circle × Circle) :=
  propLogic107 _ _ Shared00.fact222 Shared00.fact222 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact459 : SecondCountableTopology (sp40) :=
  propLogic55 _ _ _ fact458 Shared03.fact1042 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact460 : ¬(BaireSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact1022 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact461 : T0Space (sp40) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared03.fact1046 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact462 : TopologyByExample.TDSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1880 Shared00.fact884 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : T1Space (sp42) :=
  propLogic55 _ _ _ Shared02.fact1956 Shared00.fact1051 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact1049 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(T2Space (sp42)) :=
  propLogic44 _ _ _ Shared00.fact1052 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : TopologyByExample.DSpace (sp42) :=
  propLogic55 _ _ _ Shared02.fact1939 Shared00.fact868 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact890 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact882 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic44 _ _ _ Shared00.fact856 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact878 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact858 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact862 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared00.fact1048 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : CompactSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared00.fact1046 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : LocallyCompactSpace (sp42) :=
  propLogic55 _ _ _ fact81 Shared00.fact1050 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(PrespectralSpace (sp42)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact876 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact1053 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact480 : ¬(Finite (sp42)) :=
  propLogic44 _ _ _ Shared00.fact870 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact481 : ¬(Countable (sp42)) :=
  propLogic44 _ _ _ Shared00.fact866 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact482 : FirstCountableTopology (sp42) :=
  propLogic55 _ _ _ Shared03.fact1875 Shared00.fact872 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : SecondCountableTopology (sp42) :=
  propLogic55 _ _ _ fact458 Shared00.fact880 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact484 : ¬(BaireSpace (sp42)) :=
  propLogic44 _ _ _ Shared00.fact860 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact485 : T0Space (sp42) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared00.fact886 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact486 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic18 _ _ fact413 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty (sp19) := by
  have h1068 : Nonempty TopologyByExample.RealScottSpace := condition236
  let : Nonempty TopologyByExample.RealScottSpace := h1068
  have h1067 : Nonempty (sp19) := inferInstance
  exact h1067
private theorem fact488 : ¬(T1Space (sp8)) :=
  have _h1069 : Nonempty (sp19) := condition487
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1072 : Nonempty (sp19) := condition487
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact490 : ¬(T2Space (sp8)) :=
  have _h1075 : Nonempty (sp19) := condition487
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic18 _ _ fact417 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact492 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic18 _ _ fact418 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact493 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic18 _ _ fact420 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact494 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic16 _ _ fact422 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact495 : LocallyCompactSpace (sp8) :=
  propLogic16 _ _ fact425 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact496 : ¬(PrespectralSpace (sp8)) :=
  propLogic18 _ _ fact426 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact497 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic18 _ _ fact427 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact498 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1092 : Nonempty (sp19) := condition487
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact499 : ¬(Finite (sp8)) :=
  propLogic18 _ _ fact429 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact500 : ¬(Countable (sp8)) :=
  propLogic18 _ _ fact430 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact501 : ¬(BaireSpace (sp8)) :=
  propLogic18 _ _ fact431 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact502 : ¬(T1Space (sp47)) :=
  propLogic50 _ _ _ Shared02.fact1337 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact503 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact1292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact504 : ¬(T2Space (sp47)) :=
  propLogic50 _ _ _ Shared01.fact1297 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact505 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact506 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact1298 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact507 : ¬(Finite (sp47)) :=
  propLogic50 _ _ _ Shared01.fact1291 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact508 : ¬(Countable (sp47)) :=
  propLogic50 _ _ _ Shared03.fact1728 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact509 : TopologyByExample.TDSpace (sp73) :=
  propLogic87 _ _ _ Shared03.fact1880 Shared03.fact90 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(T1Space (sp73)) :=
  propLogic53 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic53 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(T2Space (sp73)) :=
  propLogic53 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(TopologyByExample.DSpace (sp73)) :=
  propLogic53 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic53 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic53 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic50 _ _ _ fact365 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : ¬(TopologyByExample.ScottTopologySpace (Circle × Circle)) :=
  have _h1132 : Nonempty Circle := condition83
  have _h1133 : Nonempty Circle := condition83
  propLogic120 _ _ _ Shared00.fact224 («conditional_rule.product-scott-transfers» (X := (Circle)) (Y := (Circle)))
private theorem fact518 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic50 _ _ _ fact517 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic50 _ _ _ fact368 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic50 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact51 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : CompactSpace (sp73) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared03.fact267 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : LocallyCompactSpace (sp73) :=
  propLogic87 _ _ _ fact81 Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(PrespectralSpace (sp73)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared03.fact603 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic53 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(Finite (sp73)) :=
  propLogic53 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(Countable (sp73)) :=
  propLogic50 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : FirstCountableTopology (sp73) :=
  propLogic87 _ _ _ Shared03.fact1875 Shared03.fact68 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : SecondCountableTopology (sp73) :=
  propLogic87 _ _ _ fact458 Shared03.fact81 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(BaireSpace (sp73)) :=
  propLogic53 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : T0Space (sp73) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact89 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : ¬(T1Space (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(T2Space (sp45)) :=
  propLogic44 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : TopologyByExample.DSpace (sp45) :=
  propLogic55 _ _ _ Shared02.fact1939 Shared03.fact208 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic44 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic44 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic44 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic44 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared03.fact199 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : CompactSpace (sp45) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared02.fact331 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : LocallyCompactSpace (sp45) :=
  propLogic55 _ _ _ fact81 Shared01.fact1062 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(PrespectralSpace (sp45)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared01.fact1043 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : ¬(Finite (sp45)) :=
  propLogic44 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : ¬(Countable (sp45)) :=
  propLogic41 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : FirstCountableTopology (sp45) :=
  propLogic55 _ _ _ Shared03.fact1875 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : SecondCountableTopology (sp45) :=
  propLogic55 _ _ _ fact458 Shared03.fact227 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : ¬(BaireSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : T0Space (sp45) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared03.fact243 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : TopologyByExample.TDSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1880 Shared03.fact1044 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : T1Space (sp75) :=
  propLogic87 _ _ _ Shared02.fact1956 Shared03.fact205 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : ¬(T2Space (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : TopologyByExample.DSpace (sp75) :=
  propLogic87 _ _ _ Shared02.fact1939 Shared03.fact206 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact565 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact567 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact568 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact569 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact194 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact570 : CompactSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared03.fact1025 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact571 : LocallyCompactSpace (sp75) :=
  propLogic87 _ _ _ fact81 Shared03.fact193 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact572 : ¬(PrespectralSpace (sp75)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact573 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared02.fact422 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact575 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact576 : ¬(Finite (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact577 : ¬(Countable (sp75)) :=
  propLogic50 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact578 : FirstCountableTopology (sp75) :=
  propLogic87 _ _ _ Shared03.fact1875 Shared03.fact214 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact579 : SecondCountableTopology (sp75) :=
  propLogic87 _ _ _ fact458 Shared03.fact213 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact580 : ¬(BaireSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact581 : T0Space (sp75) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact241 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact582 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1827 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition583 : Nonempty (sp47) := by
  have h1266 : Nonempty TopologyByExample.RealScottSpace := condition236
  let : Nonempty TopologyByExample.RealScottSpace := h1266
  have h1265 : Nonempty (sp47) := inferInstance
  exact h1265
private theorem fact584 : ¬(T1Space (sp28)) :=
  have _h1267 : Nonempty (sp47) := condition583
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact585 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1270 : Nonempty (sp47) := condition583
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact586 : ¬(T2Space (sp28)) :=
  have _h1273 : Nonempty (sp47) := condition583
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact587 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic18 _ _ Shared00.fact1812 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact588 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1815 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact589 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1817 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact590 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic16 _ _ Shared00.fact1824 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact591 : LocallyCompactSpace (sp28) :=
  propLogic16 _ _ Shared00.fact1825 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact592 : ¬(PrespectralSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1820 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact593 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ fact505 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1290 : Nonempty (sp47) := condition583
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact595 : ¬(Finite (sp28)) :=
  propLogic18 _ _ fact507 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact596 : ¬(Countable (sp28)) :=
  propLogic18 _ _ fact508 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact597 : ¬(BaireSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1816 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact598 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic49 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact599 : ¬(T1Space (sp6)) :=
  propLogic49 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact600 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic49 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact601 : ¬(T2Space (sp6)) :=
  propLogic49 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact602 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact101 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact603 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic51 _ _ _ fact602 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact138 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic51 _ _ _ fact604 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact607 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic51 _ _ _ fact606 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact608 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic49 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact609 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact118 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact610 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic51 _ _ _ fact609 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact73 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact612 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic51 _ _ _ fact611 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact613 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact76 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact614 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic51 _ _ _ fact613 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact615 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact571 Shared01.fact92 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact616 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact198 fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact617 : ¬(CompactSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact618 : ¬(CompactSpace (sp6)) :=
  propLogic51 _ _ _ fact617 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact619 : LocallyCompactSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact570 Shared01.fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact620 : LocallyCompactSpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact197 fact619 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact621 : PrespectralSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact568 Shared01.fact1251 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : PrespectralSpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact1612 fact621 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact623 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact79 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic51 _ _ _ fact623 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact625 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic51 _ _ _ fact625 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact627 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic49 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact628 : ¬(Finite (sp6)) :=
  propLogic49 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact629 : Countable (sp32) :=
  propLogic55 _ _ _ Shared03.fact572 Shared01.fact98 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact630 : Countable (sp6) :=
  propLogic52 _ _ _ Shared03.fact215 fact629 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact631 : FirstCountableTopology (sp32) :=
  propLogic55 _ _ _ Shared03.fact575 Shared01.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact632 : FirstCountableTopology (sp6) :=
  propLogic52 _ _ _ Shared03.fact217 fact631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact633 : SecondCountableTopology (sp32) :=
  propLogic55 _ _ _ Shared03.fact585 Shared01.fact121 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact634 : SecondCountableTopology (sp6) :=
  propLogic52 _ _ _ Shared03.fact216 fact633 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact635 : ¬(BaireSpace (sp32)) :=
  propLogic44 _ _ _ Shared01.fact1250 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact636 : ¬(BaireSpace (sp6)) :=
  propLogic51 _ _ _ fact635 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact637 : T0Space (sp32) :=
  propLogic55 _ _ _ Shared03.fact586 Shared01.fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact638 : T0Space (sp6) :=
  propLogic52 _ _ _ Shared03.fact242 fact637 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp32)))
private theorem fact639 : TopologyByExample.TDSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact589 Shared01.fact130 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact640 : ¬(T1Space (sp32)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact641 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact642 : ¬(T2Space (sp32)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact643 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic44 _ _ _ Shared01.fact68 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact645 : ¬(Finite (sp32)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact646 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic49 _ _ _ Shared03.fact1401 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact647 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic44 _ _ _ fact646 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact648 : ¬(T1Space (sp3)) :=
  propLogic41 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact650 : ¬(T2Space (sp3)) :=
  propLogic41 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact651 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact652 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact654 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic49 _ _ _ Shared03.fact1402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact655 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic44 _ _ _ fact654 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic49 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic44 _ _ _ fact656 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact658 : PrespectralSpace (sp13) :=
  propLogic52 _ _ _ Shared03.fact1412 Shared03.fact1546 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact659 : PrespectralSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact604 fact658 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic51 _ _ _ Shared03.fact1561 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic44 _ _ _ fact660 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact663 : ¬(Finite (sp3)) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact664 : TopologyByExample.TDSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact1044 Shared03.fact1891 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact665 : T1Space (sp69) :=
  propLogic87 _ _ _ Shared03.fact205 Shared03.fact1297 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact667 : ¬(T2Space (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact668 : TopologyByExample.DSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact206 Shared03.fact1895 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact669 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact670 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact671 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact672 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact673 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact674 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact675 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact194 Shared03.fact1271 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact676 : CompactSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact1025 Shared03.fact1264 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact677 : LocallyCompactSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact193 Shared03.fact1270 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact678 : PrespectralSpace (sp69) :=
  propLogic87 _ _ _ Shared03.fact192 Shared03.fact1269 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact679 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  propLogic53 _ _ _ Shared03.fact1894 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact680 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic53 _ _ _ Shared03.fact1897 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact682 : ¬(Finite (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact683 : Countable (sp69) :=
  propLogic87 _ _ _ Shared03.fact1018 Shared03.fact1276 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact684 : FirstCountableTopology (sp69) :=
  propLogic87 _ _ _ Shared03.fact214 Shared03.fact1287 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact685 : SecondCountableTopology (sp69) :=
  propLogic87 _ _ _ Shared03.fact213 Shared03.fact1275 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact686 : ¬(BaireSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact687 : T0Space (sp69) :=
  propLogic87 _ _ _ Shared03.fact241 Shared03.fact1298 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact688 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic51 _ _ _ Shared02.fact902 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact689 : ¬(T1Space (sp23)) :=
  propLogic49 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact691 : ¬(T2Space (sp23)) :=
  propLogic49 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact692 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic51 _ _ _ Shared02.fact858 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact693 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic51 _ _ _ Shared02.fact914 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact694 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic51 _ _ _ Shared02.fact899 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact695 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic51 _ _ _ Shared02.fact815 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact696 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic51 _ _ _ Shared02.fact820 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact697 : PrespectralSpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1149 Shared01.fact1599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact700 : ¬(Finite (sp23)) :=
  propLogic49 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact701 : ¬(T1Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact702 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact703 : ¬(T2Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact704 : PrespectralSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact568 Shared01.fact1599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact706 : PrespectralSpace (TopologyByExample.OpenExtension (sp22)) :=
  propLogic16 _ _ fact704 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact707 : TopologicalSpace.NoetherianSpace (sp53) :=
  propLogic87 _ _ _ Shared03.fact266 Shared03.fact1411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact708 : ¬(Finite (sp53)) :=
  propLogic50 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact709 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp48)) :=
  propLogic16 _ _ fact11 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact710 : TopologyByExample.TDSpace (sp43) :=
  propLogic55 _ _ _ Shared03.fact1880 Shared03.fact1074 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact711 : T1Space (sp43) :=
  propLogic55 _ _ _ Shared02.fact1956 Shared03.fact1076 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact712 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact713 : ¬(T2Space (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1077 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact714 : TopologyByExample.DSpace (sp43) :=
  propLogic55 _ _ _ Shared02.fact1939 Shared03.fact1065 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact715 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1078 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact716 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1073 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact717 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1054 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact718 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1071 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact719 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1055 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact720 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1058 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact721 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared03.fact1062 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact722 : CompactSpace (sp43) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared03.fact1060 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact723 : LocallyCompactSpace (sp43) :=
  propLogic55 _ _ _ fact81 Shared03.fact1069 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact724 : ¬(PrespectralSpace (sp43)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact725 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1059 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact726 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1070 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1079 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact728 : ¬(Finite (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1066 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : ¬(Countable (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1063 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : ¬(FirstCountableTopology (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1067 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : ¬(SecondCountableTopology (sp43)) :=
  propLogic44 _ _ _ Shared03.fact1072 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact732 : BaireSpace (sp43) :=
  propLogic55 _ _ _ Shared03.fact1865 Shared03.fact1057 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact733 : T0Space (sp43) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared03.fact1075 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact734 : TopologyByExample.TDSpace (sp12) :=
  propLogic52 _ _ _ fact29 Shared03.fact963 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : ¬(T1Space (sp12)) :=
  propLogic51 _ _ _ Shared03.fact966 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact954 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact737 : ¬(T2Space (sp12)) :=
  propLogic51 _ _ _ Shared03.fact968 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact738 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact947 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact739 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact969 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact740 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact961 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact741 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic51 _ _ _ Shared03.fact928 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact742 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact959 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact931 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact937 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic52 _ _ _ fact44 Shared03.fact944 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact746 : ¬(CompactSpace (sp12)) :=
  propLogic49 _ _ _ fact48 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact747 : LocallyCompactSpace (sp12) :=
  propLogic52 _ _ _ fact43 Shared03.fact955 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact748 : PrespectralSpace (sp12) :=
  propLogic52 _ _ _ fact53 Shared03.fact942 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact939 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact750 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact957 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic51 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : ¬(Finite (sp12)) :=
  propLogic51 _ _ _ Shared03.fact949 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(Countable (sp12)) :=
  propLogic51 _ _ _ Shared03.fact946 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : ¬(FirstCountableTopology (sp12)) :=
  propLogic49 _ _ _ fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : ¬(SecondCountableTopology (sp12)) :=
  propLogic51 _ _ _ Shared03.fact960 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : BaireSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact65 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact757 : BaireSpace (sp12) :=
  propLogic52 _ _ _ fact756 Shared03.fact936 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : T0Space (sp12) :=
  propLogic52 _ _ _ fact66 Shared03.fact965 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : TopologyByExample.TDSpace (sp46) :=
  propLogic43 _ _ _ fact29 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition760 : Nonempty TopologyByExample.ThomasPlank := by
  have h1623 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h1623
private theorem fact761 : ¬(T1Space (sp46)) :=
  have _h1624 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1625 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact635 («conditional_rule.product-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact762 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1628 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1629 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic96 _ _ _ Shared03.fact627 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact763 : ¬(T2Space (sp46)) :=
  have _h1632 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1633 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact636 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact764 : TopologyByExample.DSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact765 : TopologyByExample.DSpace (sp46) :=
  propLogic43 _ _ _ fact764 Shared03.fact624 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact766 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact27 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact767 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic6 _ _ fact766 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact768 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic43 _ _ _ fact767 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact769 : TopologyByExample.SoberSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact27 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact770 : TopologyByExample.SoberSpace (sp46) :=
  propLogic43 _ _ _ fact769 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact771 : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact772 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h1652 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1653 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ fact771 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank) :=
  propLogic20 _ _ _ fact29 fact771 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact774 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h1658 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1659 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic45 _ _ _ _ _ fact773 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact775 : ¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank) :=
  propLogic20 _ _ _ fact29 fact771 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact776 : ¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact775 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact777 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h1666 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1667 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ fact776 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact778 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h1670 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1671 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ fact775 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact779 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic43 _ _ _ fact44 Shared03.fact622 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact780 : ¬(CompactSpace (sp46)) :=
  have _h1676 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1677 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ fact48 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact781 : LocallyCompactSpace (sp46) :=
  propLogic43 _ _ _ fact43 Shared03.fact621 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact782 : PrespectralSpace (sp46) :=
  propLogic43 _ _ _ fact53 Shared03.fact617 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact783 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h1684 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1685 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic95 _ _ _ _ _ Shared03.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact784 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h1688 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1689 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact628 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact785 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1692 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1693 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact638 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact786 : ¬(Finite (sp46)) :=
  have _h1696 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1697 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic44 _ _ _ Shared03.fact625 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact787 : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ThomasPlank.not_countableChainCondition
private theorem fact788 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact787 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ThomasPlank)))
private theorem fact789 : ¬(Countable TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact788 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact790 : ¬(Countable (sp46)) :=
  have _h1704 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1705 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic41 _ _ _ fact789 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact791 : ¬(FirstCountableTopology (sp46)) :=
  have _h1708 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic12 _ _ fact60 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact792 : ¬(SecondCountableTopology (sp46)) :=
  have _h1711 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic12 _ _ fact62 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact793 : BaireSpace (sp46) :=
  have _h1714 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1715 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition170
  propLogic94 _ _ _ _ _ _ _ fact756 Shared03.fact621 Shared03.fact637 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact794 : T0Space (sp46) :=
  propLogic43 _ _ _ fact66 Shared03.fact632 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact795 : TopologyByExample.TDSpace (sp57) :=
  propLogic43 _ _ _ fact29 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact796 : T1Space (sp57) :=
  propLogic43 _ _ _ fact28 Shared03.fact922 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1725 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1725
private theorem fact798 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1724 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1726 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic96 _ _ _ Shared03.fact953 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact799 : ¬(T2Space (sp57)) :=
  have _h1729 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1730 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact967 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact800 : TopologyByExample.DSpace (sp57) :=
  propLogic43 _ _ _ fact764 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact801 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic43 _ _ _ fact767 Shared03.fact935 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact802 : TopologyByExample.SoberSpace (sp57) :=
  propLogic43 _ _ _ fact769 Shared03.fact934 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact803 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h1739 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1740 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact925 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact804 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h1743 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1744 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic48 _ _ _ _ _ Shared03.fact958 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact805 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h1747 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1748 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact930 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact806 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h1751 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1752 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact929 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact807 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic43 _ _ _ fact44 Shared03.fact943 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact808 : ¬(CompactSpace (sp57)) :=
  have _h1757 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1758 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic41 _ _ _ fact48 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact809 : LocallyCompactSpace (sp57) :=
  propLogic43 _ _ _ fact43 Shared03.fact933 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact810 : PrespectralSpace (sp57) :=
  propLogic43 _ _ _ fact53 Shared03.fact932 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact811 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h1765 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1766 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic95 _ _ _ _ _ Shared03.fact938 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h1769 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1770 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact956 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact813 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1773 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1774 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact923 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact814 : ¬(Finite (sp57)) :=
  have _h1777 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1778 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact948 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact815 : ¬(Countable (sp57)) :=
  have _h1781 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1782 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic44 _ _ _ Shared03.fact945 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact816 : ¬(FirstCountableTopology (sp57)) :=
  have _h1785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic12 _ _ fact60 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact817 : ¬(SecondCountableTopology (sp57)) :=
  have _h1788 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic12 _ _ fact62 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact818 : BaireSpace (sp57) :=
  have _h1791 : Nonempty TopologyByExample.ThomasPlank := condition760
  have _h1792 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition797
  propLogic94 _ _ _ _ _ _ _ fact756 Shared03.fact933 Shared03.fact935 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact819 : T0Space (sp57) :=
  propLogic43 _ _ _ fact66 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact820 : ¬(T2Space (sp70)) :=
  propLogic53 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact821 : TopologyByExample.SoberSpace (sp70) :=
  propLogic87 _ _ _ Shared01.fact1861 Shared00.fact789 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact822 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic53 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact823 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact824 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact825 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact826 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact827 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact828 : ¬(PrespectralSpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic53 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact831 : ¬(Finite (sp70)) :=
  propLogic53 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact832 : ¬(FirstCountableTopology (sp70)) :=
  propLogic53 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact833 : ¬(SecondCountableTopology (sp70)) :=
  propLogic53 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact834 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact1002 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact835 : ¬(T1Space (sp34)) :=
  propLogic44 _ _ _ Shared03.fact1005 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact996 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact837 : ¬(T2Space (sp34)) :=
  propLogic44 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact838 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact993 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact839 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact1007 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact840 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact1000 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact841 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic44 _ _ _ Shared03.fact974 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact842 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact998 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact843 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact977 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact844 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact984 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact845 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared03.fact991 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact846 : CompactSpace (sp34) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared03.fact988 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact847 : LocallyCompactSpace (sp34) :=
  propLogic55 _ _ _ fact81 Shared03.fact997 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact848 : ¬(PrespectralSpace (sp34)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact849 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared03.fact986 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact851 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact852 : ¬(Finite (sp34)) :=
  propLogic44 _ _ _ Shared03.fact994 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact853 : ¬(Countable (sp34)) :=
  propLogic44 _ _ _ Shared03.fact992 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact854 : ¬(FirstCountableTopology (sp34)) :=
  propLogic44 _ _ _ Shared03.fact995 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact855 : ¬(SecondCountableTopology (sp34)) :=
  propLogic44 _ _ _ Shared03.fact999 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact856 : BaireSpace (sp34) :=
  propLogic55 _ _ _ Shared03.fact1865 Shared03.fact983 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact857 : T0Space (sp34) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared03.fact1004 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact858 : TopologyByExample.TDSpace (sp24) :=
  propLogic16 _ _ fact96 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition859 : Nonempty (Circle × Circle) := by
  have h1877 : Nonempty Circle := condition83
  let : Nonempty Circle := h1877
  have h1878 : Nonempty Circle := condition83
  let : Nonempty Circle := h1878
  have h1876 : Nonempty (Circle × Circle) := inferInstance
  exact h1876
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition860 : Nonempty (sp50) := by
  have h1879 : Nonempty (Circle × Circle) := condition859
  let : Nonempty (Circle × Circle) := h1879
  have h1875 : Nonempty (sp50) := inferInstance
  exact h1875
private theorem fact861 : ¬(T1Space (sp24)) :=
  have _h1880 : Nonempty (sp50) := condition860
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1883 : Nonempty (sp50) := condition860
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact863 : ¬(T2Space (sp24)) :=
  have _h1886 : Nonempty (sp50) := condition860
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact864 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic18 _ _ fact100 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic18 _ _ fact101 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic18 _ _ fact102 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic15 _ _ fact103 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic46 _ _ _ fact104 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic18 _ _ fact105 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic18 _ _ fact106 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic16 _ _ fact107 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact872 : CompactSpace (sp24) :=
  propLogic16 _ _ fact108 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact873 : LocallyCompactSpace (sp24) :=
  propLogic16 _ _ fact109 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact874 : ¬(PrespectralSpace (sp24)) :=
  propLogic18 _ _ fact110 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact875 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic16 _ _ fact111 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic18 _ _ fact112 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1915 : Nonempty (sp50) := condition860
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact878 : ¬(Finite (sp24)) :=
  propLogic18 _ _ fact114 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact879 : ¬(Countable (sp24)) :=
  propLogic18 _ _ fact115 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact880 : ¬(FirstCountableTopology (sp24)) :=
  propLogic18 _ _ fact116 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact881 : ¬(SecondCountableTopology (sp24)) :=
  propLogic18 _ _ fact117 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact882 : BaireSpace (sp24) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact883 : T0Space (sp24) :=
  propLogic16 _ _ fact119 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact884 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1093 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact885 : ¬(T1Space (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1096 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1088 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact887 : ¬(T2Space (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1097 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact888 : TopologyByExample.DSpace (sp51) :=
  propLogic55 _ _ _ Shared02.fact1939 Shared01.fact1085 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact889 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1098 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact890 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1092 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact891 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1074 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1090 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1075 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1077 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared01.fact1083 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact896 : CompactSpace (sp51) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared01.fact1081 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact897 : LocallyCompactSpace (sp51) :=
  propLogic55 _ _ _ fact81 Shared01.fact1089 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact898 : ¬(PrespectralSpace (sp51)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact899 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared01.fact1079 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1099 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact902 : ¬(Finite (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1086 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact903 : ¬(Countable (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1084 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact904 : ¬(FirstCountableTopology (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1087 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact905 : ¬(SecondCountableTopology (sp51)) :=
  propLogic44 _ _ _ Shared01.fact1091 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact906 : BaireSpace (sp51) :=
  propLogic55 _ _ _ Shared03.fact1865 Shared01.fact1076 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact907 : T0Space (sp51) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared01.fact1094 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact908 : TopologyByExample.TDSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact1880 Shared03.fact378 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact909 : T1Space (sp76) :=
  propLogic87 _ _ _ Shared02.fact1956 Shared03.fact330 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact910 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic53 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact911 : ¬(T2Space (sp76)) :=
  propLogic53 _ _ _ Shared01.fact438 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact912 : TopologyByExample.DSpace (sp76) :=
  propLogic87 _ _ _ Shared02.fact1939 Shared03.fact331 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact913 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic53 _ _ _ Shared03.fact332 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact914 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic53 _ _ _ Shared03.fact333 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact915 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic53 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic53 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact917 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic53 _ _ _ Shared03.fact335 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact918 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic53 _ _ _ Shared03.fact334 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact919 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact354 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact920 : CompactSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared03.fact345 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact921 : LocallyCompactSpace (sp76) :=
  propLogic87 _ _ _ fact81 Shared03.fact353 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact922 : ¬(PrespectralSpace (sp76)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact923 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared01.fact424 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact925 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic53 _ _ _ Shared01.fact440 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact926 : ¬(Finite (sp76)) :=
  propLogic53 _ _ _ Shared03.fact367 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact927 : ¬(Countable (sp76)) :=
  propLogic53 _ _ _ Shared03.fact359 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact928 : ¬(FirstCountableTopology (sp76)) :=
  propLogic53 _ _ _ Shared03.fact324 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact929 : ¬(SecondCountableTopology (sp76)) :=
  propLogic53 _ _ _ Shared03.fact366 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact930 : BaireSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact1865 Shared03.fact1056 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact931 : T0Space (sp76) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact392 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact932 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic53 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact933 : ¬(T1Space (sp74)) :=
  propLogic53 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic53 _ _ _ Shared01.fact1239 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact935 : ¬(T2Space (sp74)) :=
  propLogic53 _ _ _ Shared01.fact1246 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact936 : TopologyByExample.DSpace (sp74) :=
  propLogic87 _ _ _ Shared02.fact1939 Shared03.fact1152 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact937 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic87 _ _ _ Shared02.fact1958 Shared03.fact982 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact938 : TopologyByExample.SoberSpace (sp74) :=
  propLogic87 _ _ _ Shared01.fact1861 Shared03.fact981 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact939 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic53 _ _ _ Shared03.fact972 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic53 _ _ _ Shared02.fact1255 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact941 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic53 _ _ _ Shared03.fact976 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact942 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic53 _ _ _ Shared03.fact975 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact943 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact990 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact944 : CompactSpace (sp74) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared03.fact987 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact945 : LocallyCompactSpace (sp74) :=
  propLogic87 _ _ _ fact81 Shared03.fact980 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact946 : ¬(PrespectralSpace (sp74)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact947 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared01.fact1330 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact949 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic53 _ _ _ Shared01.fact1336 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact950 : ¬(Finite (sp74)) :=
  propLogic53 _ _ _ Shared01.fact1238 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact951 : ¬(Countable (sp74)) :=
  propLogic53 _ _ _ Shared03.fact1842 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact952 : ¬(FirstCountableTopology (sp74)) :=
  propLogic53 _ _ _ Shared03.fact971 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact953 : ¬(SecondCountableTopology (sp74)) :=
  propLogic53 _ _ _ Shared02.fact1224 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact954 : BaireSpace (sp74) :=
  propLogic87 _ _ _ Shared03.fact1865 Shared01.fact1329 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact955 : T0Space (sp74) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact1003 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact956 : TopologyByExample.TDSpace (sp65) :=
  propLogic2 _ _ fact29 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact957 : ¬(T1Space (sp65)) :=
  have _h2076 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact958 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2079 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact959 : ¬(T2Space (sp65)) :=
  have _h2082 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact960 : TopologyByExample.DSpace (sp65) :=
  propLogic2 _ _ fact764 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact961 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic2 _ _ fact767 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact962 : TopologyByExample.SoberSpace (sp65) :=
  propLogic2 _ _ fact769 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact963 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic12 _ _ fact771 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact964 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic130 _ _ _ fact773 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact965 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic10 _ _ fact776 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact966 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic10 _ _ fact775 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact967 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic2 _ _ fact44 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact968 : ¬(CompactSpace (sp65)) :=
  propLogic10 _ _ fact48 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact969 : LocallyCompactSpace (sp65) :=
  propLogic2 _ _ fact43 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact970 : PrespectralSpace (sp65) :=
  propLogic2 _ _ fact53 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact971 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ fact766 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact972 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic2 _ _ fact971 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic10 _ _ fact973 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2115 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact976 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact977 : ¬(Finite (sp65)) :=
  propLogic10 _ _ fact976 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact978 : ¬(Countable (sp65)) :=
  propLogic10 _ _ fact789 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact979 : ¬(FirstCountableTopology (sp65)) :=
  propLogic10 _ _ fact60 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact980 : ¬(SecondCountableTopology (sp65)) :=
  propLogic10 _ _ fact62 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact981 : BaireSpace (sp65) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact982 : T0Space (sp65) :=
  propLogic2 _ _ fact66 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact983 : TopologyByExample.TDSpace (sp66) :=
  propLogic2 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact984 : ¬(T1Space (sp66)) :=
  have _h2134 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2137 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact986 : ¬(T2Space (sp66)) :=
  have _h2140 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact987 : TopologyByExample.DSpace (sp66) :=
  propLogic2 _ _ fact764 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact988 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic2 _ _ fact767 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact989 : TopologyByExample.SoberSpace (sp66) :=
  propLogic2 _ _ fact769 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic10 _ _ fact771 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact991 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic10 _ _ fact773 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic10 _ _ fact776 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic10 _ _ fact775 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact994 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic2 _ _ fact44 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact995 : CompactSpace (sp66) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact996 : LocallyCompactSpace (sp66) :=
  propLogic2 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact997 : PrespectralSpace (sp66) :=
  propLogic2 _ _ fact53 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact998 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic2 _ _ fact971 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic10 _ _ fact973 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2169 : Nonempty TopologyByExample.ThomasPlank := condition760
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1001 : ¬(Finite (sp66)) :=
  propLogic10 _ _ fact976 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1002 : ¬(Countable (sp66)) :=
  propLogic10 _ _ fact789 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1003 : ¬(FirstCountableTopology (sp66)) :=
  propLogic10 _ _ fact60 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1004 : ¬(SecondCountableTopology (sp66)) :=
  propLogic10 _ _ fact62 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1005 : BaireSpace (sp66) :=
  propLogic2 _ _ fact756 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1006 : T0Space (sp66) :=
  propLogic2 _ _ fact66 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1007 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic18 _ _ Shared01.fact1739 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1008 : Nonempty (sp72) := by
  have h2188 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h2188
  have h2189 : Nonempty (WithDiscreteTopology ℝ) := condition202
  let : Nonempty (WithDiscreteTopology ℝ) := h2189
  have h2187 : Nonempty (sp72) := inferInstance
  exact h2187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1009 : Nonempty (sp15) := by
  have h2190 : Nonempty (sp72) := condition1008
  let : Nonempty (sp72) := h2190
  have h2186 : Nonempty (sp15) := inferInstance
  exact h2186
private theorem fact1010 : ¬(T1Space (sp4)) :=
  have _h2191 : Nonempty (sp15) := condition1009
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2194 : Nonempty (sp15) := condition1009
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1012 : ¬(T2Space (sp4)) :=
  have _h2197 : Nonempty (sp15) := condition1009
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1013 : TopologyByExample.DSpace (sp4) :=
  propLogic16 _ _ Shared01.fact1736 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic18 _ _ fact196 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ fact197 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ fact198 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic46 _ _ _ fact199 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic18 _ _ fact200 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic18 _ _ fact201 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic16 _ _ Shared01.fact1734 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1021 : ¬(CompactSpace (sp4)) :=
  propLogic18 _ _ fact204 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1022 : LocallyCompactSpace (sp4) :=
  propLogic16 _ _ fact206 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1023 : ¬(PrespectralSpace (sp4)) :=
  propLogic18 _ _ fact208 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1024 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic18 _ _ fact210 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ fact212 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2226 : Nonempty (sp15) := condition1009
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1027 : ¬(Finite (sp4)) :=
  propLogic18 _ _ fact214 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1028 : ¬(Countable (sp4)) :=
  propLogic18 _ _ Shared01.fact1735 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1029 : FirstCountableTopology (sp4) :=
  propLogic16 _ _ Shared01.fact1737 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1030 : ¬(SecondCountableTopology (sp4)) :=
  propLogic18 _ _ Shared01.fact1738 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1031 : BaireSpace (sp4) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1032 : T0Space (sp4) :=
  propLogic16 _ _ Shared01.fact1740 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1033 : TopologyByExample.TDSpace (sp72) :=
  propLogic33 _ _ _ Shared03.fact165 Shared01.fact567 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1034 : T1Space (sp72) :=
  propLogic33 _ _ _ Shared03.fact139 Shared03.fact1376 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h2245 : Nonempty TopologyByExample.Telophase := condition0
  have _h2246 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic89 _ _ _ Shared02.fact2018 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1036 : ¬(T2Space (sp72)) :=
  have _h2249 : Nonempty TopologyByExample.Telophase := condition0
  have _h2250 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic50 _ _ _ Shared02.fact2019 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1037 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic33 _ _ _ Shared02.fact1369 Shared01.fact568 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1038 : TopologyByExample.SoberSpace (sp72) :=
  propLogic33 _ _ _ Shared02.fact1363 Shared01.fact565 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1039 : ¬(AlexandrovDiscrete (sp72)) :=
  have _h2257 : Nonempty TopologyByExample.Telophase := condition0
  have _h2258 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic50 _ _ _ Shared03.fact1176 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1040 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  have _h2261 : Nonempty TopologyByExample.Telophase := condition0
  have _h2262 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic54 _ _ _ _ _ Shared03.fact1195 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1041 : ¬(TopologyByExample.BSpace (sp72)) :=
  have _h2265 : Nonempty TopologyByExample.Telophase := condition0
  have _h2266 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic50 _ _ _ Shared03.fact1175 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1042 : ¬(TopologyByExample.CSpace (sp72)) :=
  have _h2269 : Nonempty TopologyByExample.Telophase := condition0
  have _h2270 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic50 _ _ _ Shared03.fact1180 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h2273 : Nonempty TopologyByExample.Telophase := condition0
  have _h2274 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic50 _ _ _ Shared02.fact2020 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1044 : ¬(Finite (sp72)) :=
  have _h2277 : Nonempty TopologyByExample.Telophase := condition0
  have _h2278 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic53 _ _ _ Shared03.fact1344 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1045 : BaireSpace (sp72) :=
  have _h2281 : Nonempty TopologyByExample.Telophase := condition0
  have _h2282 : Nonempty (WithDiscreteTopology ℝ) := condition202
  propLogic90 _ _ _ _ _ _ _ Shared02.fact1344 Shared03.fact1351 Shared01.fact568 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact954 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1047 : ¬(T2Space (sp21)) :=
  propLogic44 _ _ _ Shared03.fact968 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1048 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact969 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1049 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact961 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1050 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic44 _ _ _ Shared03.fact928 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1051 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact959 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1052 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact931 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact937 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1054 : LocallyCompactSpace (sp21) :=
  propLogic55 _ _ _ fact81 Shared03.fact955 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : ¬(PrespectralSpace (sp21)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1056 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact939 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact957 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(Finite (sp21)) :=
  propLogic44 _ _ _ Shared03.fact949 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1060 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic49 _ _ _ Shared03.fact1401 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1061 : ¬(T1Space (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1679 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1062 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1672 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1063 : ¬(T2Space (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1681 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1064 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1667 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1682 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1066 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1677 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1067 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic49 _ _ _ Shared03.fact1402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1068 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic52 _ _ _ Shared03.fact1427 Shared00.fact1675 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic49 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1070 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic49 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1071 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic52 _ _ _ Shared03.fact1414 Shared00.fact1665 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1072 : ¬(CompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1662 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1073 : LocallyCompactSpace (sp7) :=
  propLogic52 _ _ _ Shared03.fact1413 Shared00.fact1673 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1074 : PrespectralSpace (sp7) :=
  propLogic52 _ _ _ Shared03.fact1412 Shared00.fact1664 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1075 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1661 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1076 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1674 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1077 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1687 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1078 : ¬(Finite (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1669 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1079 : ¬(Countable (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1666 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1080 : FirstCountableTopology (sp7) :=
  propLogic52 _ _ _ Shared03.fact1420 Shared00.fact1670 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1081 : ¬(SecondCountableTopology (sp7)) :=
  propLogic51 _ _ _ Shared00.fact1676 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1082 : BaireSpace (sp7) :=
  propLogic52 _ _ _ Shared03.fact1407 Shared00.fact1660 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1083 : T0Space (sp7) :=
  propLogic52 _ _ _ Shared03.fact1400 Shared00.fact1678 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1084 : ¬(T1Space (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1307 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1086 : ¬(T2Space (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1308 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1087 : TopologyByExample.DSpace (sp35) :=
  propLogic52 _ _ _ Shared02.fact2021 Shared00.fact1288 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1088 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic52 _ _ _ Shared02.fact1156 Shared00.fact1309 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1089 : TopologyByExample.SoberSpace (sp35) :=
  propLogic52 _ _ _ Shared02.fact1155 Shared00.fact1302 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1090 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1310 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1091 : ¬(Finite (sp35)) :=
  propLogic51 _ _ _ Shared00.fact1289 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1092 : BaireSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact1407 Shared00.fact1273 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1093 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1034 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1094 : ¬(T1Space (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1037 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1027 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1096 : ¬(T2Space (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1039 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1097 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1016 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1098 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1040 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1099 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1033 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1100 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic44 _ _ _ Shared00.fact992 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1101 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1029 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1102 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic41 _ _ _ fact368 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic41 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic55 _ _ _ Shared03.fact1870 Shared00.fact1011 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : CompactSpace (sp31) :=
  propLogic55 _ _ _ Shared03.fact1867 Shared00.fact1006 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : LocallyCompactSpace (sp31) :=
  propLogic55 _ _ _ fact81 Shared00.fact1028 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : ¬(PrespectralSpace (sp31)) :=
  propLogic41 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic55 _ _ _ Shared02.fact1924 Shared00.fact1004 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1109 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic41 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1045 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : ¬(Finite (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1019 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1112 : ¬(Countable (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1014 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1113 : FirstCountableTopology (sp31) :=
  propLogic55 _ _ _ Shared03.fact1875 Shared00.fact1023 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1114 : ¬(SecondCountableTopology (sp31)) :=
  propLogic44 _ _ _ Shared00.fact1031 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1115 : BaireSpace (sp31) :=
  propLogic55 _ _ _ Shared03.fact1865 Shared00.fact999 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : T0Space (sp31) :=
  propLogic55 _ _ _ Shared03.fact1885 Shared00.fact1035 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : TopologyByExample.TDSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact1880 Shared03.fact424 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1118 : ¬(T1Space (sp60)) :=
  propLogic53 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic53 _ _ _ Shared03.fact421 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1120 : ¬(T2Space (sp60)) :=
  propLogic53 _ _ _ Shared03.fact426 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1121 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic53 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1122 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic53 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1123 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic53 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic50 _ _ _ fact365 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1125 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic53 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic50 _ _ _ fact368 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic50 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1128 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact411 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1129 : CompactSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared03.fact408 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1130 : LocallyCompactSpace (sp60) :=
  propLogic87 _ _ _ fact81 Shared03.fact410 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1131 : ¬(PrespectralSpace (sp60)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1132 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared03.fact407 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic53 _ _ _ Shared03.fact429 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1135 : ¬(Finite (sp60)) :=
  propLogic53 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1136 : ¬(Countable (sp60)) :=
  propLogic53 _ _ _ Shared03.fact413 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1137 : FirstCountableTopology (sp60) :=
  propLogic87 _ _ _ Shared03.fact1875 Shared03.fact417 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1138 : ¬(SecondCountableTopology (sp60)) :=
  propLogic53 _ _ _ Shared03.fact422 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1139 : BaireSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact1865 Shared03.fact404 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1140 : T0Space (sp60) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact419 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1141 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1978 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1142 : ¬(T1Space (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1980 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1143 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1973 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1144 : ¬(T2Space (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1981 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1145 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1801 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1146 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1820 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1147 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic51 _ _ _ Shared03.fact1814 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1148 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1961 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1149 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact1378 Shared03.fact1810 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1962 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1151 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1964 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1152 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact1352 Shared02.fact1968 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1153 : ¬(CompactSpace (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1345 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1154 : LocallyCompactSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact1351 Shared02.fact1974 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1155 : PrespectralSpace (sp27) :=
  propLogic52 _ _ _ Shared01.fact555 Shared02.fact1967 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1156 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact1795 Shared03.fact1799 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1367 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1158 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic51 _ _ _ Shared02.fact1983 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1159 : ¬(Finite (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1344 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1160 : ¬(Countable (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1357 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1161 : FirstCountableTopology (sp27) :=
  propLogic52 _ _ _ Shared03.fact1418 Shared03.fact1806 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1162 : ¬(SecondCountableTopology (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1382 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1163 : BaireSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact1341 Shared03.fact1792 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1164 : T0Space (sp27) :=
  propLogic52 _ _ _ Shared03.fact1388 Shared03.fact1818 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact1165 : TopologyByExample.DSpace (sp61) :=
  propLogic55 _ _ _ Shared03.fact1377 Shared02.fact2021 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1166 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic55 _ _ _ Shared01.fact568 Shared02.fact1156 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1167 : TopologyByExample.SoberSpace (sp61) :=
  propLogic55 _ _ _ Shared01.fact565 Shared02.fact1155 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1168 : PrespectralSpace (sp61) :=
  propLogic55 _ _ _ Shared01.fact555 Shared03.fact1412 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1169 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic55 _ _ _ Shared03.fact1795 Shared03.fact1455 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1170 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic16 _ _ Shared03.fact1193 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact1171 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp39)) :=
  propLogic16 _ _ fact434 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1172 : TopologyByExample.TDSpace (sp18) :=
  propLogic16 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1173 : Nonempty (sp42) := by
  have h2540 : Nonempty (Circle × Circle) := condition859
  let : Nonempty (Circle × Circle) := h2540
  have h2539 : Nonempty (sp42) := inferInstance
  exact h2539
private theorem fact1174 : ¬(T1Space (sp18)) :=
  have _h2541 : Nonempty (sp42) := condition1173
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1175 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2544 : Nonempty (sp42) := condition1173
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1176 : ¬(T2Space (sp18)) :=
  have _h2547 : Nonempty (sp42) := condition1173
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1177 : TopologyByExample.DSpace (sp18) :=
  propLogic16 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1178 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1179 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1180 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic15 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1181 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic46 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1182 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic18 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1183 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic18 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1184 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic16 _ _ fact473 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1185 : CompactSpace (sp18) :=
  propLogic16 _ _ fact474 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1186 : LocallyCompactSpace (sp18) :=
  propLogic16 _ _ fact475 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1187 : ¬(PrespectralSpace (sp18)) :=
  propLogic18 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1188 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic18 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1189 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic18 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1190 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2576 : Nonempty (sp42) := condition1173
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1191 : ¬(Finite (sp18)) :=
  propLogic18 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1192 : ¬(Countable (sp18)) :=
  propLogic18 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1193 : FirstCountableTopology (sp18) :=
  propLogic16 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1194 : SecondCountableTopology (sp18) :=
  propLogic16 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1195 : BaireSpace (sp18) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1196 : T0Space (sp18) :=
  propLogic16 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1197 : TopologyByExample.TDSpace (sp67) :=
  propLogic2 _ _ Shared03.fact165 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1198 : ¬(T1Space (sp67)) :=
  have _h2593 : Nonempty TopologyByExample.Telophase := condition0
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1199 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2596 : Nonempty TopologyByExample.Telophase := condition0
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1200 : ¬(T2Space (sp67)) :=
  have _h2599 : Nonempty TopologyByExample.Telophase := condition0
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1201 : TopologyByExample.DSpace (sp67) :=
  propLogic2 _ _ Shared03.fact140 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1202 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic2 _ _ Shared02.fact1369 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1203 : TopologyByExample.SoberSpace (sp67) :=
  propLogic2 _ _ Shared02.fact1363 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic10 _ _ Shared03.fact1176 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1205 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic10 _ _ Shared03.fact1195 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic10 _ _ Shared03.fact1175 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic10 _ _ Shared03.fact1180 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1208 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic2 _ _ Shared03.fact127 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1209 : CompactSpace (sp67) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1210 : LocallyCompactSpace (sp67) :=
  propLogic2 _ _ Shared03.fact126 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1211 : ¬(PrespectralSpace (sp67)) :=
  propLogic10 _ _ Shared03.fact123 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1212 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  propLogic10 _ _ Shared03.fact115 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic10 _ _ Shared03.fact152 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2628 : Nonempty TopologyByExample.Telophase := condition0
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1215 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ Shared03.fact115 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1216 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic3 _ _ fact1215 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Telophase)))
private theorem fact1217 : ¬(Finite (sp67)) :=
  propLogic10 _ _ fact1216 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1218 : ¬(Countable (sp67)) :=
  propLogic10 _ _ Shared03.fact136 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1219 : FirstCountableTopology (sp67) :=
  propLogic2 _ _ Shared03.fact1190 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1220 : SecondCountableTopology (sp67) :=
  propLogic2 _ _ Shared03.fact1189 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1221 : BaireSpace (sp67) :=
  propLogic2 _ _ Shared02.fact1344 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1222 : T0Space (sp67) :=
  propLogic2 _ _ Shared03.fact169 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1223 : TopologyByExample.TDSpace (sp68) :=
  propLogic87 _ _ _ Shared03.fact1880 Shared02.fact748 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1224 : ¬(T1Space (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1390 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1225 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1364 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1226 : ¬(T2Space (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1392 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1227 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1359 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1228 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1385 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1229 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1386 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1230 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic50 _ _ _ fact365 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1231 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic50 _ _ _ fact517 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1232 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic50 _ _ _ fact368 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1233 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic50 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1234 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact1355 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1235 : CompactSpace (sp68) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared02.fact731 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1236 : LocallyCompactSpace (sp68) :=
  propLogic87 _ _ _ fact81 Shared03.fact1354 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1237 : ¬(PrespectralSpace (sp68)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared03.fact1798 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1398 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(Finite (sp68)) :=
  propLogic53 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(Countable (sp68)) :=
  propLogic50 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : FirstCountableTopology (sp68) :=
  propLogic87 _ _ _ Shared03.fact1875 Shared03.fact1555 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : SecondCountableTopology (sp68) :=
  propLogic87 _ _ _ fact458 Shared03.fact1565 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : BaireSpace (sp68) :=
  propLogic87 _ _ _ Shared03.fact1865 Shared03.fact1342 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : T0Space (sp68) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact1384 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ fact534 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1248 : Nonempty (sp45) := by
  have h2698 : Nonempty (Circle × Circle) := condition859
  let : Nonempty (Circle × Circle) := h2698
  have h2697 : Nonempty (sp45) := inferInstance
  exact h2697
private theorem fact1249 : ¬(T1Space (sp20)) :=
  have _h2699 : Nonempty (sp45) := condition1248
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1250 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2702 : Nonempty (sp45) := condition1248
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1251 : ¬(T2Space (sp20)) :=
  have _h2705 : Nonempty (sp45) := condition1248
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1252 : TopologyByExample.DSpace (sp20) :=
  propLogic16 _ _ fact538 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1253 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ fact539 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1254 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ fact540 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1255 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ fact541 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1256 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic46 _ _ _ fact542 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1257 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact543 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1258 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact544 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1259 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic16 _ _ fact545 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1260 : CompactSpace (sp20) :=
  propLogic16 _ _ fact546 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1261 : LocallyCompactSpace (sp20) :=
  propLogic16 _ _ fact547 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1262 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact548 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1263 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic16 _ _ fact549 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1264 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact550 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1265 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2734 : Nonempty (sp45) := condition1248
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1266 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact552 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1267 : ¬(Countable (sp20)) :=
  propLogic18 _ _ fact553 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1268 : FirstCountableTopology (sp20) :=
  propLogic16 _ _ fact554 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1269 : SecondCountableTopology (sp20) :=
  propLogic16 _ _ fact555 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1270 : BaireSpace (sp20) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1271 : T0Space (sp20) :=
  propLogic16 _ _ fact557 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1272 : TopologyByExample.TDSpace (sp56) :=
  propLogic16 _ _ fact558 («conditional_rule.closed-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1273 : Nonempty (sp75) := by
  have h2752 : Nonempty (Circle × Circle) := condition859
  let : Nonempty (Circle × Circle) := h2752
  have h2751 : Nonempty (sp75) := inferInstance
  exact h2751
private theorem fact1274 : ¬(T1Space (sp56)) :=
  have _h2753 : Nonempty (sp75) := condition1273
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp75)))
private theorem fact1275 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2756 : Nonempty (sp75) := condition1273
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp75)))
private theorem fact1276 : ¬(T2Space (sp56)) :=
  have _h2759 : Nonempty (sp75) := condition1273
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp75)))
private theorem fact1277 : TopologyByExample.DSpace (sp56) :=
  propLogic16 _ _ fact562 («conditional_rule.closed-extension-d-space» (X := (sp75)))
private theorem fact1278 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic18 _ _ fact563 («conditional_rule.closed-extension-well-filtered» (X := (sp75)))
private theorem fact1279 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic18 _ _ fact564 («conditional_rule.closed-extension-sober» (X := (sp75)))
private theorem fact1280 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic15 _ _ fact565 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp75)))
private theorem fact1281 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic46 _ _ _ fact566 («conditional_rule.closed-extension-scott» (X := (sp75)))
private theorem fact1282 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic18 _ _ fact567 («conditional_rule.closed-extension-b-space» (X := (sp75)))
private theorem fact1283 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic18 _ _ fact568 («conditional_rule.closed-extension-c-space» (X := (sp75)))
private theorem fact1284 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic16 _ _ fact569 («conditional_rule.closed-extension-core-compact» (X := (sp75)))
private theorem fact1285 : CompactSpace (sp56) :=
  propLogic16 _ _ fact570 («conditional_rule.closed-extension-compact» (X := (sp75)))
private theorem fact1286 : LocallyCompactSpace (sp56) :=
  propLogic16 _ _ fact571 («conditional_rule.closed-extension-locally-compact» (X := (sp75)))
private theorem fact1287 : ¬(PrespectralSpace (sp56)) :=
  propLogic18 _ _ fact572 («conditional_rule.closed-extension-compact-open-basis» (X := (sp75)))
private theorem fact1288 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic16 _ _ fact573 («conditional_rule.closed-extension-coherent» (X := (sp75)))
private theorem fact1289 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic18 _ _ fact574 («conditional_rule.closed-extension-noetherian» (X := (sp75)))
private theorem fact1290 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2788 : Nonempty (sp75) := condition1273
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact1291 : ¬(Finite (sp56)) :=
  propLogic18 _ _ fact576 («conditional_rule.closed-extension-finite» (X := (sp75)))
private theorem fact1292 : ¬(Countable (sp56)) :=
  propLogic18 _ _ fact577 («conditional_rule.closed-extension-countable» (X := (sp75)))
private theorem fact1293 : FirstCountableTopology (sp56) :=
  propLogic16 _ _ fact578 («conditional_rule.closed-extension-first-countable» (X := (sp75)))
private theorem fact1294 : SecondCountableTopology (sp56) :=
  propLogic16 _ _ fact579 («conditional_rule.closed-extension-second-countable» (X := (sp75)))
private theorem fact1295 : BaireSpace (sp56) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp75)))
private theorem fact1296 : T0Space (sp56) :=
  propLogic16 _ _ fact581 («conditional_rule.closed-extension-t0» (X := (sp75)))
private theorem fact1297 : ¬(TopologyByExample.TDSpace (sp71)) :=
  propLogic53 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1298 : ¬(T1Space (sp71)) :=
  propLogic53 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1299 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic53 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1300 : ¬(T2Space (sp71)) :=
  propLogic53 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1301 : TopologyByExample.DSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact1939 Shared03.fact207 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1302 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact1958 Shared03.fact797 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1303 : TopologyByExample.SoberSpace (sp71) :=
  propLogic87 _ _ _ Shared01.fact1861 Shared03.fact796 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1304 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic53 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1305 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic50 _ _ _ fact517 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1306 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic50 _ _ _ fact368 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1307 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic50 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1308 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic87 _ _ _ Shared03.fact1870 Shared03.fact198 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1309 : CompactSpace (sp71) :=
  propLogic87 _ _ _ Shared03.fact1867 Shared03.fact1609 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : LocallyCompactSpace (sp71) :=
  propLogic87 _ _ _ fact81 Shared03.fact197 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : ¬(PrespectralSpace (sp71)) :=
  propLogic50 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact1924 Shared03.fact766 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1314 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic53 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : ¬(Finite (sp71)) :=
  propLogic53 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : ¬(Countable (sp71)) :=
  propLogic50 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : FirstCountableTopology (sp71) :=
  propLogic87 _ _ _ Shared03.fact1875 Shared03.fact217 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : SecondCountableTopology (sp71) :=
  propLogic87 _ _ _ fact458 Shared03.fact216 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1319 : BaireSpace (sp71) :=
  propLogic87 _ _ _ Shared03.fact1865 Shared02.fact714 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : T0Space (sp71) :=
  propLogic87 _ _ _ Shared03.fact1885 Shared03.fact242 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic18 _ _ fact598 («conditional_rule.closed-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1322 : Nonempty (sp6) := by
  have h2854 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  let : Nonempty TopologyByExample.NatTopScottSpace := h2854
  have h2853 : Nonempty (sp6) := inferInstance
  exact h2853
private theorem fact1323 : ¬(T1Space (sp0)) :=
  have _h2855 : Nonempty (sp6) := condition1322
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp6)))
private theorem fact1324 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2858 : Nonempty (sp6) := condition1322
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6)))
private theorem fact1325 : ¬(T2Space (sp0)) :=
  have _h2861 : Nonempty (sp6) := condition1322
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp6)))
private theorem fact1326 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic18 _ _ fact603 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1327 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic18 _ _ fact605 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1328 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic18 _ _ fact607 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic15 _ _ fact608 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1330 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic46 _ _ _ fact610 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1331 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic18 _ _ fact612 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1332 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic18 _ _ fact614 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1333 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic16 _ _ fact616 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1334 : ¬(CompactSpace (sp0)) :=
  propLogic18 _ _ fact618 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1335 : LocallyCompactSpace (sp0) :=
  propLogic16 _ _ fact620 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1336 : PrespectralSpace (sp0) :=
  propLogic16 _ _ fact622 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1337 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic18 _ _ fact624 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1338 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic18 _ _ fact626 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1339 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2890 : Nonempty (sp6) := condition1322
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1340 : ¬(Finite (sp0)) :=
  propLogic18 _ _ fact628 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1341 : Countable (sp0) :=
  propLogic16 _ _ fact630 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1342 : FirstCountableTopology (sp0) :=
  propLogic16 _ _ fact632 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1343 : SecondCountableTopology (sp0) :=
  propLogic16 _ _ fact634 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1344 : BaireSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1345 : T0Space (sp0) :=
  propLogic16 _ _ fact638 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1346 : TopologyByExample.TDSpace (sp10) :=
  propLogic16 _ _ fact639 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1347 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2908 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2908
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1348 : Nonempty (sp32) := by
  have h2909 : Nonempty TopologyByExample.KhalimskyLine := condition1347
  let : Nonempty TopologyByExample.KhalimskyLine := h2909
  have h2907 : Nonempty (sp32) := inferInstance
  exact h2907
private theorem fact1349 : ¬(T1Space (sp10)) :=
  have _h2910 : Nonempty (sp32) := condition1348
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1350 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2913 : Nonempty (sp32) := condition1348
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1351 : ¬(T2Space (sp10)) :=
  have _h2916 : Nonempty (sp32) := condition1348
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1352 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic18 _ _ fact602 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1353 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic18 _ _ fact604 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1354 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ fact606 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic15 _ _ fact643 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1356 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic46 _ _ _ fact609 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1357 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic18 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1358 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic18 _ _ fact613 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1359 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic16 _ _ fact615 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1360 : ¬(CompactSpace (sp10)) :=
  propLogic18 _ _ fact617 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1361 : LocallyCompactSpace (sp10) :=
  propLogic16 _ _ fact619 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1362 : PrespectralSpace (sp10) :=
  propLogic16 _ _ fact621 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1363 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic18 _ _ fact623 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic18 _ _ fact625 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2945 : Nonempty (sp32) := condition1348
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1366 : ¬(Finite (sp10)) :=
  propLogic18 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1367 : Countable (sp10) :=
  propLogic16 _ _ fact629 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1368 : FirstCountableTopology (sp10) :=
  propLogic16 _ _ fact631 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1369 : SecondCountableTopology (sp10) :=
  propLogic16 _ _ fact633 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1370 : BaireSpace (sp10) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1371 : T0Space (sp10) :=
  propLogic16 _ _ fact637 («conditional_rule.closed-extension-t0» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1372 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h2961 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h2961
private theorem fact1373 : ¬(TopologyByExample.TDSpace (sp58)) :=
  have _h2962 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h2963 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic44 _ _ _ Shared03.fact237 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1374 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic44 _ _ _ fact1373 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1375 : ¬(T1Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1376 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1377 : ¬(T2Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1378 : TopologyByExample.DSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact1895 Shared03.fact207 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : TopologyByExample.DSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact573 fact1378 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1380 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact1902 Shared03.fact797 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact593 fact1380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1382 : TopologyByExample.SoberSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact1899 Shared03.fact796 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : TopologyByExample.SoberSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact587 fact1382 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1384 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h2986 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h2987 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic44 _ _ _ Shared03.fact1501 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1385 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic44 _ _ _ fact1384 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1386 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h2992 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h2993 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic45 _ _ _ _ _ Shared03.fact1898 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1387 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic44 _ _ _ fact1386 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1388 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h2998 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h2999 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic41 _ _ _ Shared03.fact1893 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1389 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic44 _ _ _ fact1388 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1390 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h3004 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3005 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic41 _ _ _ Shared03.fact1892 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1391 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic44 _ _ _ fact1390 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1392 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact1271 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1393 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact571 fact1392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1394 : ¬(CompactSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1395 : LocallyCompactSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact1270 Shared03.fact197 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : LocallyCompactSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact570 fact1395 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1397 : PrespectralSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact1269 Shared03.fact1612 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : PrespectralSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact568 fact1397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1399 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h3024 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3025 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic42 _ _ _ _ _ Shared03.fact1894 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1400 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic44 _ _ _ fact1399 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1401 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1402 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1403 : ¬(Finite (sp25)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1404 : Countable (sp58) :=
  propLogic43 _ _ _ Shared03.fact1276 Shared03.fact215 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1405 : Countable (sp25) :=
  propLogic55 _ _ _ Shared03.fact572 fact1404 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1406 : FirstCountableTopology (sp58) :=
  propLogic43 _ _ _ Shared03.fact1287 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1407 : FirstCountableTopology (sp25) :=
  propLogic55 _ _ _ Shared03.fact575 fact1406 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1408 : SecondCountableTopology (sp58) :=
  propLogic43 _ _ _ Shared03.fact1275 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1409 : SecondCountableTopology (sp25) :=
  propLogic55 _ _ _ Shared03.fact585 fact1408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1410 : BaireSpace (sp58) :=
  have _h3048 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3049 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic94 _ _ _ _ _ _ _ Shared03.fact1260 Shared03.fact197 Shared03.fact797 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1411 : BaireSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact561 fact1410 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1412 : T0Space (sp58) :=
  propLogic43 _ _ _ Shared03.fact1298 Shared03.fact242 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1413 : T0Space (sp25) :=
  propLogic55 _ _ _ Shared03.fact586 fact1412 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1414 : TopologyByExample.TDSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact589 Shared03.fact1891 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1415 : ¬(T1Space (sp59)) :=
  propLogic50 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1416 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1417 : ¬(T2Space (sp59)) :=
  propLogic50 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1418 : TopologyByExample.DSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact573 Shared03.fact1895 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1419 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact593 Shared03.fact1902 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1420 : TopologyByExample.SoberSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact587 Shared03.fact1899 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1421 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic53 _ _ _ Shared03.fact1890 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1422 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact1898 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1423 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact1893 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1424 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact1892 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1425 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact571 Shared03.fact1271 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1426 : ¬(CompactSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1427 : LocallyCompactSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact570 Shared03.fact1270 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1428 : PrespectralSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact568 Shared03.fact1269 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1429 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact1894 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1430 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1431 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1432 : ¬(Finite (sp59)) :=
  propLogic50 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1433 : Countable (sp59) :=
  propLogic87 _ _ _ Shared03.fact572 Shared03.fact1276 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1434 : FirstCountableTopology (sp59) :=
  propLogic87 _ _ _ Shared03.fact575 Shared03.fact1287 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1435 : SecondCountableTopology (sp59) :=
  propLogic87 _ _ _ Shared03.fact585 Shared03.fact1275 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1436 : BaireSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact561 Shared03.fact1260 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1437 : T0Space (sp59) :=
  propLogic87 _ _ _ Shared03.fact586 Shared03.fact1298 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1438 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic49 _ _ _ Shared03.fact1401 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1439 : ¬(T1Space (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1571 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1440 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1558 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1441 : ¬(T2Space (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1572 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1442 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1553 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1443 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1573 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1444 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1568 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1445 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic49 _ _ _ Shared03.fact1402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic49 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1447 : PrespectralSpace (sp2) :=
  propLogic52 _ _ _ Shared03.fact1412 Shared03.fact1547 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1448 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1562 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1449 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1574 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1450 : ¬(Finite (sp2)) :=
  propLogic51 _ _ _ Shared03.fact1554 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1451 : ¬(T1Space (sp13)) :=
  propLogic51 _ _ _ Shared00.fact1200 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1452 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic51 _ _ _ Shared00.fact1184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1453 : ¬(T2Space (sp13)) :=
  propLogic51 _ _ _ Shared00.fact1205 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1454 : TopologyByExample.DSpace (sp13) :=
  propLogic52 _ _ _ Shared02.fact2021 Shared00.fact1173 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1455 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic52 _ _ _ Shared02.fact1156 Shared00.fact1207 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1456 : TopologyByExample.SoberSpace (sp13) :=
  propLogic52 _ _ _ Shared02.fact1155 Shared00.fact1194 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1457 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic51 _ _ _ Shared00.fact1208 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1458 : ¬(Finite (sp13)) :=
  propLogic51 _ _ _ Shared00.fact1175 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1459 : BaireSpace (sp13) :=
  propLogic52 _ _ _ Shared03.fact1407 Shared03.fact1539 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1460 : TopologyByExample.TDSpace (sp38) :=
  propLogic16 _ _ fact664 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1461 : Nonempty (CofiniteTopology ℕ) := by
  have h3153 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3153
  have h3152 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3153
    exact (inferInstance))
  exact h3152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1462 : Nonempty (sp69) := by
  have h3154 : Nonempty (CofiniteTopology ℕ) := condition1461
  let : Nonempty (CofiniteTopology ℕ) := h3154
  have h3151 : Nonempty (sp69) := inferInstance
  exact h3151
private theorem fact1463 : ¬(T1Space (sp38)) :=
  have _h3155 : Nonempty (sp69) := condition1462
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1464 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3158 : Nonempty (sp69) := condition1462
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1465 : ¬(T2Space (sp38)) :=
  have _h3161 : Nonempty (sp69) := condition1462
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1466 : TopologyByExample.DSpace (sp38) :=
  propLogic16 _ _ fact668 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1467 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic18 _ _ fact669 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1468 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic18 _ _ fact670 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1469 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic15 _ _ fact671 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1470 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic46 _ _ _ fact672 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1471 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic18 _ _ fact673 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1472 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic18 _ _ fact674 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1473 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic16 _ _ fact675 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1474 : CompactSpace (sp38) :=
  propLogic16 _ _ fact676 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1475 : LocallyCompactSpace (sp38) :=
  propLogic16 _ _ fact677 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1476 : PrespectralSpace (sp38) :=
  propLogic16 _ _ fact678 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1477 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic18 _ _ fact679 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1478 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic18 _ _ fact680 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3190 : Nonempty (sp69) := condition1462
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1480 : ¬(Finite (sp38)) :=
  propLogic18 _ _ fact682 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1481 : Countable (sp38) :=
  propLogic16 _ _ fact683 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1482 : FirstCountableTopology (sp38) :=
  propLogic16 _ _ fact684 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1483 : SecondCountableTopology (sp38) :=
  propLogic16 _ _ fact685 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1484 : BaireSpace (sp38) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1485 : T0Space (sp38) :=
  propLogic16 _ _ fact687 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1486 : ¬(T1Space (sp58)) :=
  have _h3205 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3206 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic44 _ _ _ Shared03.fact1498 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3209 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3210 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic96 _ _ _ Shared02.fact718 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1488 : ¬(T2Space (sp58)) :=
  have _h3213 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3214 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic44 _ _ _ Shared02.fact722 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1489 : CompactSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact1264 Shared03.fact1609 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h3219 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3220 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic41 _ _ _ Shared03.fact1897 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3223 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3224 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic44 _ _ _ Shared02.fact724 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1492 : ¬(Finite (sp58)) :=
  have _h3227 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  have _h3228 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic44 _ _ _ Shared03.fact1519 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1493 : TopologyByExample.TDSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1891 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1494 : ¬(T1Space (sp62)) :=
  have _h3233 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1495 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3236 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1496 : ¬(T2Space (sp62)) :=
  have _h3239 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1497 : TopologyByExample.DSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1895 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1498 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1902 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1499 : TopologyByExample.SoberSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1899 («conditional_rule.open-extension-sober» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1500 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic10 _ _ Shared03.fact1890 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1501 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic10 _ _ Shared03.fact1898 («conditional_rule.open-extension-scott» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1502 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic10 _ _ Shared03.fact1893 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1503 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic10 _ _ Shared03.fact1892 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1504 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1271 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1505 : CompactSpace (sp62) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1506 : LocallyCompactSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1270 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1507 : PrespectralSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1269 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1508 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic10 _ _ Shared03.fact1894 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1509 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic10 _ _ Shared03.fact1897 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3268 : Nonempty TopologyByExample.TwoLimitSequence := condition1372
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1511 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ Shared03.fact1894 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1512 : ¬(Finite TopologyByExample.TwoLimitSequence) :=
  propLogic3 _ _ fact1511 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1513 : ¬(Finite (sp62)) :=
  propLogic10 _ _ fact1512 («conditional_rule.open-extension-finite» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1514 : Countable (sp62) :=
  propLogic2 _ _ Shared03.fact1276 («conditional_rule.open-extension-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1515 : FirstCountableTopology (sp62) :=
  propLogic2 _ _ Shared03.fact1287 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1516 : SecondCountableTopology (sp62) :=
  propLogic2 _ _ Shared03.fact1275 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1517 : BaireSpace (sp62) :=
  propLogic2 _ _ Shared03.fact1260 («conditional_rule.open-extension-baire» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1518 : T0Space (sp62) :=
  propLogic2 _ _ Shared03.fact1298 («conditional_rule.open-extension-t0» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic44 _ _ _ Shared02.fact1978 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1520 : ¬(T1Space (sp17)) :=
  propLogic41 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic41 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1522 : ¬(T2Space (sp17)) :=
  propLogic41 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1523 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic44 _ _ _ Shared03.fact1801 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic44 _ _ _ Shared03.fact1820 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic44 _ _ _ Shared03.fact1814 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic44 _ _ _ Shared02.fact1961 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1527 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic44 _ _ _ Shared02.fact1962 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1528 : PrespectralSpace (sp17) :=
  propLogic55 _ _ _ Shared03.fact1149 Shared02.fact1967 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1529 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic41 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1530 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic41 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1531 : ¬(Finite (sp17)) :=
  propLogic41 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp44)))
private theorem fact1532 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic53 _ _ _ Shared03.fact1401 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1533 : ¬(T1Space (sp54)) :=
  propLogic50 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1534 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic50 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1535 : ¬(T2Space (sp54)) :=
  propLogic50 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1536 : TopologyByExample.DSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact821 Shared02.fact2021 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1537 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact1169 Shared02.fact1156 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1538 : TopologyByExample.SoberSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact1158 Shared02.fact1155 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1539 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic53 _ _ _ Shared03.fact1402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1540 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic53 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1541 : CompactSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact265 Shared02.fact1161 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1542 : PrespectralSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact1149 Shared03.fact1412 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic50 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic50 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1545 : ¬(Finite (sp54)) :=
  propLogic50 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1546 : Countable (sp54) :=
  propLogic87 _ _ _ Shared03.fact277 Shared03.fact1650 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1547 : BaireSpace (sp54) :=
  propLogic87 _ _ _ Shared03.fact1146 Shared03.fact1407 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1548 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic44 _ _ _ Shared02.fact1978 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1549 : ¬(T1Space (sp16)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1551 : ¬(T2Space (sp16)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1552 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic44 _ _ _ Shared03.fact1801 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic44 _ _ _ Shared03.fact1820 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1554 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic44 _ _ _ Shared03.fact1814 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1555 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic44 _ _ _ Shared02.fact1961 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1556 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic44 _ _ _ Shared02.fact1962 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1557 : PrespectralSpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact568 Shared02.fact1967 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1558 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1559 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1560 : ¬(Finite (sp16)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1561 : TopologyByExample.DSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact573 Shared02.fact2021 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1562 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact593 Shared02.fact1156 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1563 : TopologyByExample.SoberSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact587 Shared02.fact1155 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1564 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact564 Shared03.fact1455 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1565 : Countable (sp52) :=
  propLogic87 _ _ _ Shared03.fact572 Shared03.fact1650 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1566 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic18 _ _ fact1548 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1567 : Nonempty (sp16) := by
  have h3384 : Nonempty TopologyByExample.KhalimskyLine := condition1347
  let : Nonempty TopologyByExample.KhalimskyLine := h3384
  have h3383 : Nonempty (sp16) := inferInstance
  exact h3383
private theorem fact1568 : ¬(T1Space (sp5)) :=
  have _h3385 : Nonempty (sp16) := condition1567
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact1569 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h3388 : Nonempty (sp16) := condition1567
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact1570 : ¬(T2Space (sp5)) :=
  have _h3391 : Nonempty (sp16) := condition1567
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact1571 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic18 _ _ fact1552 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact1572 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic18 _ _ fact1553 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact1573 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic18 _ _ fact1554 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact1574 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic18 _ _ fact1555 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact1575 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic16 _ _ Shared00.fact1507 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact1576 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic18 _ _ fact1556 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact1577 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic18 _ _ Shared00.fact1485 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact1578 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic16 _ _ Shared00.fact1497 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact1579 : CompactSpace (sp5) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact1580 : LocallyCompactSpace (sp5) :=
  propLogic16 _ _ Shared00.fact1504 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact1581 : PrespectralSpace (sp5) :=
  propLogic16 _ _ fact1557 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact1582 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic16 _ _ Shared00.fact1489 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact1583 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic18 _ _ fact1558 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact1584 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h3420 : Nonempty (sp16) := condition1567
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1585 : ¬(Finite (sp5)) :=
  propLogic18 _ _ fact1560 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact1586 : Countable (sp5) :=
  propLogic16 _ _ Shared00.fact1500 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact1587 : FirstCountableTopology (sp5) :=
  propLogic16 _ _ Shared00.fact1502 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact1588 : SecondCountableTopology (sp5) :=
  propLogic16 _ _ Shared00.fact1509 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact1589 : BaireSpace (sp5) :=
  propLogic16 _ _ Shared00.fact1482 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact1590 : T0Space (sp5) :=
  propLogic16 _ _ Shared00.fact1511 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact1591 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic18 _ _ Shared02.fact1622 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1592 : Nonempty (sp52) := by
  have h3438 : Nonempty TopologyByExample.KhalimskyLine := condition1347
  let : Nonempty TopologyByExample.KhalimskyLine := h3438
  have h3437 : Nonempty (sp52) := inferInstance
  exact h3437
private theorem fact1593 : ¬(T1Space (sp30)) :=
  have _h3439 : Nonempty (sp52) := condition1592
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact1594 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3442 : Nonempty (sp52) := condition1592
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact1595 : ¬(T2Space (sp30)) :=
  have _h3445 : Nonempty (sp52) := condition1592
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact1596 : TopologyByExample.DSpace (sp30) :=
  propLogic16 _ _ fact1561 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact1597 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic16 _ _ fact1562 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact1598 : TopologyByExample.SoberSpace (sp30) :=
  propLogic16 _ _ fact1563 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact1599 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic18 _ _ Shared02.fact1600 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact1600 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic16 _ _ Shared02.fact1620 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact1601 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic18 _ _ Shared02.fact1601 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact1602 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic18 _ _ Shared02.fact1605 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact1603 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic16 _ _ Shared02.fact1609 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact1604 : CompactSpace (sp30) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact1605 : LocallyCompactSpace (sp30) :=
  propLogic16 _ _ Shared02.fact1618 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact1606 : PrespectralSpace (sp30) :=
  propLogic16 _ _ Shared02.fact1608 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact1607 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic16 _ _ fact1564 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact1608 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ Shared02.fact1619 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact1609 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3474 : Nonempty (sp52) := condition1592
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1610 : ¬(Finite (sp30)) :=
  propLogic18 _ _ Shared02.fact1610 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact1611 : Countable (sp30) :=
  propLogic16 _ _ fact1565 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact1612 : FirstCountableTopology (sp30) :=
  propLogic16 _ _ Shared02.fact1611 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact1613 : SecondCountableTopology (sp30) :=
  propLogic16 _ _ Shared02.fact1621 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact1614 : BaireSpace (sp30) :=
  propLogic16 _ _ Shared02.fact1604 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact1615 : T0Space (sp30) :=
  propLogic16 _ _ Shared02.fact1623 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact1616 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic55 _ _ _ Shared03.fact1411 Shared03.fact1362 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1617 : TopologyByExample.TDSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1592 Shared03.fact1891 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1618 : T1Space (sp14) :=
  propLogic87 _ _ _ Shared02.fact1573 Shared03.fact1297 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic50 _ _ _ Shared00.fact28 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1620 : ¬(T2Space (sp14)) :=
  propLogic50 _ _ _ Shared00.fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1621 : TopologyByExample.DSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1574 Shared03.fact1895 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1589 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1538 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1585 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1543 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1542 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1565 Shared03.fact1271 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1629 : CompactSpace (sp14) :=
  propLogic87 _ _ _ Shared00.fact18 Shared03.fact1264 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1630 : LocallyCompactSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1581 Shared03.fact1270 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1631 : PrespectralSpace (sp14) :=
  propLogic87 _ _ _ Shared00.fact20 Shared03.fact1269 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1632 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1554 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1583 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic50 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1635 : ¬(Finite (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1577 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1636 : Countable (sp14) :=
  propLogic87 _ _ _ Shared02.fact1540 Shared03.fact1276 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1637 : ¬(FirstCountableTopology (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1537 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1638 : ¬(SecondCountableTopology (sp14)) :=
  propLogic50 _ _ _ Shared02.fact1541 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1639 : BaireSpace (sp14) :=
  propLogic87 _ _ _ Shared02.fact1546 Shared03.fact1260 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1640 : T0Space (sp14) :=
  propLogic87 _ _ _ Shared02.fact1596 Shared03.fact1298 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
-- 10001000000111000000000: open-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared02.fact801, Shared02.fact805, fact3, fact4, Shared02.fact797, fact5, fact6, fact7, fact8, fact9, fact10, Shared02.fact792, Shared02.fact790, fact12, fact13, fact14, fact15, fact16, fact17, Shared02.fact794, fact18, fact19, fact21⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (14353 : Nat).testBit i.val) :=
  Core.mk_realises 14353 (dec_true Shared02.fact801) (dec_false Shared02.fact805) (dec_false fact3) (dec_false fact4) (dec_true Shared02.fact797) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true Shared02.fact792) (dec_true Shared02.fact790) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false Shared02.fact794) (dec_false fact18) (dec_false fact19) (dec_false fact21)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared02.fact803, realises38⟩
-- 11001000000111000000000: product(telophase, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact167, fact22, fact23, fact24, Shared03.fact143, Shared03.fact175, Shared03.fact163, Shared03.fact106, Shared03.fact156, Shared03.fact110, Shared03.fact113, Shared03.fact131, Shared03.fact121, fact11, Shared03.fact124, Shared03.fact116, Shared03.fact153, fact25, Shared03.fact146, Shared03.fact137, Shared03.fact148, Shared03.fact159, fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (14355 : Nat).testBit i.val) :=
  Core.mk_realises 14355 (dec_true Shared03.fact167) (dec_true fact22) (dec_false fact23) (dec_false fact24) (dec_true Shared03.fact143) (dec_false Shared03.fact175) (dec_false Shared03.fact163) (dec_false Shared03.fact106) (dec_false Shared03.fact156) (dec_false Shared03.fact110) (dec_false Shared03.fact113) (dec_true Shared03.fact131) (dec_true Shared03.fact121) (dec_true fact11) (dec_false Shared03.fact124) (dec_false Shared03.fact116) (dec_false Shared03.fact153) (dec_false fact25) (dec_false Shared03.fact146) (dec_false Shared03.fact137) (dec_false Shared03.fact148) (dec_false Shared03.fact159) (dec_false fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact171, realises39⟩
-- 10000000000101100000000: sum(thomas-plank, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact45, fact49, fact50, fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact63, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (26625 : Nat).testBit i.val) :=
  Core.mk_realises 26625 (dec_true fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_true fact45) (dec_false fact49) (dec_true fact50) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26625 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact67, realises44⟩
-- 00000000000111010000000: sum(torus, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact82, fact85, fact86, fact88, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47104 : Nat).testBit i.val) :=
  Core.mk_realises 47104 (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_true fact80) (dec_true fact82) (dec_false fact85) (dec_true fact86) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47104 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact95, realises98⟩
-- 10000000000111010000000: sum(torus, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (47105 : Nat).testBit i.val) :=
  Core.mk_realises 47105 (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47105 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact119, realises99⟩
-- 00001000000111010000000: sum(torus, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47120 : Nat).testBit i.val) :=
  Core.mk_realises 47120 (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47120 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact143, realises100⟩
-- 11001000000111010000000: sum(torus, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (47123 : Nat).testBit i.val) :=
  Core.mk_realises 47123 (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47123 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact167, realises102⟩
-- 11001000000111100001000: product(two-limit-sequence, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared00.fact1400, Shared00.fact1403, Shared00.fact1392, Shared00.fact1404, Shared00.fact1389, Shared00.fact1405, Shared00.fact1398, Shared00.fact1370, Shared00.fact1396, Shared00.fact1371, Shared00.fact1373, Shared00.fact1382, Shared00.fact1377, Shared00.fact1393, Shared00.fact1379, Shared00.fact1375, Shared00.fact1395, Shared00.fact1406, Shared00.fact1390, Shared00.fact1386, Shared00.fact1391, Shared00.fact1397, Shared00.fact1372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555027 : Nat).testBit i.val) :=
  Core.mk_realises 555027 (dec_true Shared00.fact1400) (dec_true Shared00.fact1403) (dec_false Shared00.fact1392) (dec_false Shared00.fact1404) (dec_true Shared00.fact1389) (dec_false Shared00.fact1405) (dec_false Shared00.fact1398) (dec_false Shared00.fact1370) (dec_false Shared00.fact1396) (dec_false Shared00.fact1371) (dec_false Shared00.fact1373) (dec_true Shared00.fact1382) (dec_true Shared00.fact1377) (dec_true Shared00.fact1393) (dec_true Shared00.fact1379) (dec_false Shared00.fact1375) (dec_false Shared00.fact1395) (dec_false Shared00.fact1406) (dec_false Shared00.fact1390) (dec_true Shared00.fact1386) (dec_false Shared00.fact1391) (dec_false Shared00.fact1397) (dec_false Shared00.fact1372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555027 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared00.fact1402, realises165⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact168, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact168) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact193, realises217⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared01.fact1739, Shared01.fact1741, fact194, fact195, Shared01.fact1736, fact196, fact197, fact198, fact199, fact200, fact201, Shared01.fact1734, fact204, fact206, fact208, fact210, fact212, fact213, fact214, Shared01.fact1735, Shared01.fact1737, Shared01.fact1738, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false Shared01.fact1739) (dec_false Shared01.fact1741) (dec_false fact194) (dec_false fact195) (dec_true Shared01.fact1736) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true Shared01.fact1734) (dec_false fact204) (dec_true fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false Shared01.fact1735) (dec_true Shared01.fact1737) (dec_false Shared01.fact1738) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared01.fact1740, realises229⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact216, fact217, fact218, fact219, Shared03.fact1771, Shared03.fact1785, Shared03.fact1781, fact220, Shared03.fact1777, fact221, fact223, fact225, fact226, fact228, fact229, Shared03.fact1770, fact230, fact231, fact232, fact233, Shared03.fact1774, Shared03.fact1780, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false Shared03.fact1771) (dec_false Shared03.fact1785) (dec_false Shared03.fact1781) (dec_false fact220) (dec_true Shared03.fact1777) (dec_false fact221) (dec_false fact223) (dec_true fact225) (dec_false fact226) (dec_true fact228) (dec_false fact229) (dec_false Shared03.fact1770) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true Shared03.fact1774) (dec_false Shared03.fact1780) (dec_false fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, Shared03.fact1784, realises232⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact235, fact238, fact239, fact240, Shared02.fact928, Shared02.fact986, Shared02.fact975, fact241, Shared02.fact963, fact242, fact243, fact244, Shared02.fact925, fact245, fact246, Shared02.fact924, fact247, fact248, fact249, fact250, Shared02.fact939, Shared02.fact970, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact235) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false Shared02.fact928) (dec_false Shared02.fact986) (dec_false Shared02.fact975) (dec_false fact241) (dec_true Shared02.fact963) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true Shared02.fact925) (dec_true fact245) (dec_false fact246) (dec_false Shared02.fact924) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true Shared02.fact939) (dec_false Shared02.fact970) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, Shared02.fact983, realises240⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact261, fact262, fact264, fact265, fact266, fact268, fact269, fact271, fact272, fact274, fact275, fact276, fact278, fact279, fact280, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact261) (dec_true fact262) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact268) (dec_true fact269) (dec_true fact271) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact282, realises248⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact306, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact307, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact307) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact331, realises269⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact332, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact332) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact357, realises276⟩
-- 10000000000111010000100: sum(torus, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness288 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact366, fact367, fact369, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises288 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  Core.mk_realises 1095681 (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact369) (dec_false fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow288 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact384, realises288⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact385, fact387, fact389, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact385) (dec_false fact387) (dec_false fact389) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_false fact404) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact412, realises300⟩
-- 00000000100101000000110: sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness344 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact413, fact414, fact415, fact416, Shared02.fact1806, Shared02.fact1812, Shared02.fact1810, fact417, Shared02.fact1808, fact418, fact420, fact422, fact423, fact425, fact426, Shared02.fact1805, fact427, fact428, fact429, fact430, Shared02.fact1807, Shared02.fact1809, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises344 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  Core.mk_realises 3156224 (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false Shared02.fact1806) (dec_false Shared02.fact1812) (dec_false Shared02.fact1810) (dec_false fact417) (dec_true Shared02.fact1808) (dec_false fact418) (dec_false fact420) (dec_true fact422) (dec_false fact423) (dec_true fact425) (dec_false fact426) (dec_false Shared02.fact1805) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true Shared02.fact1807) (dec_true Shared02.fact1809) (dec_false fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow344 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared02.fact1811, realises344⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1199, Shared03.fact1201, Shared03.fact1192, Shared03.fact1202, Shared03.fact1187, Shared03.fact1203, Shared03.fact1198, Shared03.fact1177, Shared03.fact1196, Shared03.fact1178, Shared03.fact1181, Shared03.fact1185, Shared03.fact1183, Shared03.fact1193, Shared03.fact1184, Shared03.fact1182, Shared03.fact1194, Shared03.fact1204, Shared03.fact1188, Shared03.fact1186, Shared03.fact1191, Shared03.fact1197, Shared03.fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared03.fact1199) (dec_false Shared03.fact1201) (dec_false Shared03.fact1192) (dec_false Shared03.fact1202) (dec_false Shared03.fact1187) (dec_false Shared03.fact1203) (dec_false Shared03.fact1198) (dec_false Shared03.fact1177) (dec_false Shared03.fact1196) (dec_false Shared03.fact1178) (dec_false Shared03.fact1181) (dec_true Shared03.fact1185) (dec_true Shared03.fact1183) (dec_true Shared03.fact1193) (dec_false Shared03.fact1184) (dec_false Shared03.fact1182) (dec_false Shared03.fact1194) (dec_false Shared03.fact1204) (dec_false Shared03.fact1188) (dec_false Shared03.fact1186) (dec_true Shared03.fact1191) (dec_true Shared03.fact1197) (dec_false Shared03.fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1200, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact390, Shared01.fact1802, fact432, fact433, Shared02.fact356, Shared02.fact400, Shared02.fact387, Shared02.fact311, Shared02.fact381, Shared02.fact320, Shared02.fact324, Shared02.fact344, Shared02.fact332, fact434, Shared02.fact335, Shared02.fact327, Shared02.fact377, fact435, Shared02.fact362, Shared02.fact350, Shared02.fact371, Shared02.fact384, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false Shared02.fact390) (dec_false Shared01.fact1802) (dec_false fact432) (dec_false fact433) (dec_true Shared02.fact356) (dec_false Shared02.fact400) (dec_false Shared02.fact387) (dec_false Shared02.fact311) (dec_false Shared02.fact381) (dec_false Shared02.fact320) (dec_false Shared02.fact324) (dec_true Shared02.fact344) (dec_true Shared02.fact332) (dec_true fact434) (dec_false Shared02.fact335) (dec_false Shared02.fact327) (dec_false Shared02.fact377) (dec_false fact435) (dec_false Shared02.fact362) (dec_false Shared02.fact350) (dec_true Shared02.fact371) (dec_true Shared02.fact384) (dec_false fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact395, realises349⟩
-- 10001000000111000000110: sum(torus, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness350 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact459, fact460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises350 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  Core.mk_realises 3160081 (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_true fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_true fact459) (dec_false fact460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow350 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact461, realises350⟩
-- 11001000000111000000110: sum(torus, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness351 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises351 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  Core.mk_realises 3160083 (dec_true fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_true fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow351 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact485, realises351⟩
-- 00000000100111000000110: open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness352 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact486, fact488, fact489, fact490, Shared01.fact845, Shared01.fact883, Shared01.fact873, fact491, Shared01.fact863, fact492, fact493, fact494, Shared01.fact842, fact495, fact496, Shared01.fact841, fact497, fact498, fact499, fact500, Shared01.fact854, Shared01.fact868, fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises352 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  Core.mk_realises 3160320 (dec_false fact486) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false Shared01.fact845) (dec_false Shared01.fact883) (dec_false Shared01.fact873) (dec_false fact491) (dec_true Shared01.fact863) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_true Shared01.fact842) (dec_true fact495) (dec_false fact496) (dec_false Shared01.fact841) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true Shared01.fact854) (dec_true Shared01.fact868) (dec_false fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow352 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared01.fact880, realises352⟩
-- 00000000100101010000110: sum(real-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness392 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared00.fact1827, fact502, fact503, fact504, Shared03.fact1458, Shared03.fact1475, Shared03.fact1470, Shared00.fact1812, Shared03.fact1464, Shared00.fact1815, Shared00.fact1817, Shared00.fact1824, Shared00.fact1819, Shared00.fact1825, Shared00.fact1820, Shared03.fact1456, fact505, fact506, fact507, fact508, Shared03.fact1462, Shared00.fact938, Shared00.fact1816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises392 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  Core.mk_realises 3188992 (dec_false Shared00.fact1827) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false Shared03.fact1458) (dec_false Shared03.fact1475) (dec_false Shared03.fact1470) (dec_false Shared00.fact1812) (dec_true Shared03.fact1464) (dec_false Shared00.fact1815) (dec_false Shared00.fact1817) (dec_true Shared00.fact1824) (dec_false Shared00.fact1819) (dec_true Shared00.fact1825) (dec_false Shared00.fact1820) (dec_true Shared03.fact1456) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true Shared03.fact1462) (dec_true Shared00.fact938) (dec_false Shared00.fact1816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow392 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact1472, realises392⟩
-- 10000000000111010000110: sum(torus, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness396 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises396 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  Core.mk_realises 3192833 (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_true fact522) (dec_true fact523) (dec_false fact524) (dec_true fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_true fact531) (dec_false fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow396 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact533, realises396⟩
-- 00001000000111010000110: sum(torus, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness397 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises397 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  Core.mk_realises 3192848 (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_true fact546) (dec_true fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_true fact555) (dec_false fact556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow397 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact557, realises397⟩
-- 11001000000111010000110: sum(torus, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness399 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises399 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  Core.mk_realises 3192851 (dec_true fact558) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_true fact570) (dec_true fact571) (dec_false fact572) (dec_true fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_true fact579) (dec_false fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow399 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℕ)), inferInstance, fact581, realises399⟩
-- 00000000100111010000110: open-extension(sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness400 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact582, fact584, fact585, fact586, Shared00.fact935, Shared00.fact942, Shared00.fact940, fact587, Shared00.fact937, fact588, fact589, fact590, Shared00.fact934, fact591, fact592, Shared00.fact933, fact593, fact594, fact595, fact596, Shared00.fact936, Shared00.fact939, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises400 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  Core.mk_realises 3193088 (dec_false fact582) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false Shared00.fact935) (dec_false Shared00.fact942) (dec_false Shared00.fact940) (dec_false fact587) (dec_true Shared00.fact937) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_true Shared00.fact934) (dec_true fact591) (dec_false fact592) (dec_true Shared00.fact933) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true Shared00.fact936) (dec_true Shared00.fact939) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow400 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared00.fact941, realises400⟩
-- 00000000000101100001110: sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness434 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact598, fact599, fact600, fact601, fact603, fact605, fact607, fact608, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact627, fact628, fact630, fact632, fact634, fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises434 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  Core.mk_realises 3696640 (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_true fact616) (dec_false fact618) (dec_true fact620) (dec_true fact622) (dec_false fact624) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true fact630) (dec_true fact632) (dec_true fact634) (dec_false fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow434 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact638, realises434⟩
-- 10000000000101100001110: sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness435 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact639, fact640, fact641, fact642, fact602, fact604, fact606, fact643, fact609, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact644, fact645, fact629, fact631, fact633, fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises435 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  Core.mk_realises 3696641 (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact643) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_true fact615) (dec_false fact617) (dec_true fact619) (dec_true fact621) (dec_false fact623) (dec_false fact625) (dec_false fact644) (dec_false fact645) (dec_true fact629) (dec_true fact631) (dec_true fact633) (dec_false fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow435 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact637, realises435⟩
-- 00000000100101100001110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness439 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact655, Shared03.fact1658, fact657, Shared03.fact1643, Shared03.fact1649, Shared03.fact1647, Shared03.fact1656, fact659, Shared03.fact1645, fact661, fact662, fact663, Shared03.fact1652, Shared03.fact1654, Shared03.fact1660, Shared03.fact1641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises439 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  Core.mk_realises 3696896 (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact655) (dec_true Shared03.fact1658) (dec_false fact657) (dec_false Shared03.fact1643) (dec_true Shared03.fact1649) (dec_false Shared03.fact1647) (dec_true Shared03.fact1656) (dec_true fact659) (dec_false Shared03.fact1645) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true Shared03.fact1652) (dec_true Shared03.fact1654) (dec_true Shared03.fact1660) (dec_false Shared03.fact1641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow439 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, Shared03.fact1662, realises439⟩
-- 11001000000111100001110: sum(cofinite-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness448 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises448 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  Core.mk_realises 3700755 (dec_true fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_false fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow448 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact687, realises448⟩
-- 00000000100111100001110: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness449 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, Shared00.fact1805, fact696, Shared00.fact1791, Shared00.fact1797, Shared00.fact1795, Shared00.fact1803, fact697, Shared00.fact1792, fact698, fact699, fact700, Shared00.fact1799, Shared00.fact1801, Shared00.fact1807, Shared00.fact1789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises449 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  Core.mk_realises 3700992 (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true Shared00.fact1805) (dec_false fact696) (dec_false Shared00.fact1791) (dec_true Shared00.fact1797) (dec_true Shared00.fact1795) (dec_true Shared00.fact1803) (dec_true fact697) (dec_false Shared00.fact1792) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true Shared00.fact1799) (dec_true Shared00.fact1801) (dec_true Shared00.fact1807) (dec_false Shared00.fact1789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow449 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared00.fact1809, realises449⟩
-- 00000000100101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness473 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨Shared02.fact903, fact701, fact702, fact703, Shared02.fact859, Shared02.fact915, Shared02.fact900, Shared02.fact816, Shared02.fact890, Shared02.fact821, Shared02.fact828, Shared02.fact849, Shared01.fact1428, Shared02.fact878, fact704, Shared02.fact836, Shared02.fact881, fact705, Shared02.fact865, Shared02.fact855, Shared02.fact872, Shared02.fact895, Shared02.fact825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises473 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  Core.mk_realises 3729664 (dec_false Shared02.fact903) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false Shared02.fact859) (dec_false Shared02.fact915) (dec_false Shared02.fact900) (dec_false Shared02.fact816) (dec_true Shared02.fact890) (dec_false Shared02.fact821) (dec_false Shared02.fact828) (dec_true Shared02.fact849) (dec_false Shared01.fact1428) (dec_true Shared02.fact878) (dec_true fact704) (dec_true Shared02.fact836) (dec_false Shared02.fact881) (dec_false fact705) (dec_false Shared02.fact865) (dec_true Shared02.fact855) (dec_true Shared02.fact872) (dec_true Shared02.fact895) (dec_false Shared02.fact825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow473 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared02.fact909, realises473⟩
-- 00000000100111110001110: open-extension(sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness483 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨Shared02.fact904, Shared02.fact911, Shared02.fact876, Shared02.fact912, Shared02.fact860, Shared02.fact916, Shared02.fact901, Shared02.fact817, Shared02.fact891, Shared02.fact822, Shared02.fact829, Shared02.fact850, Shared02.fact838, Shared02.fact879, fact706, Shared02.fact837, Shared02.fact882, Shared02.fact917, Shared02.fact866, Shared02.fact856, Shared02.fact873, Shared02.fact896, Shared02.fact826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises483 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  Core.mk_realises 3733760 (dec_false Shared02.fact904) (dec_false Shared02.fact911) (dec_false Shared02.fact876) (dec_false Shared02.fact912) (dec_false Shared02.fact860) (dec_false Shared02.fact916) (dec_false Shared02.fact901) (dec_false Shared02.fact817) (dec_true Shared02.fact891) (dec_false Shared02.fact822) (dec_false Shared02.fact829) (dec_true Shared02.fact850) (dec_true Shared02.fact838) (dec_true Shared02.fact879) (dec_true fact706) (dec_true Shared02.fact837) (dec_false Shared02.fact882) (dec_false Shared02.fact917) (dec_false Shared02.fact866) (dec_true Shared02.fact856) (dec_true Shared02.fact873) (dec_true Shared02.fact896) (dec_false Shared02.fact826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow483 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared02.fact910, realises483⟩
-- 00000000100111111001110: sum(nat-upper-alexandrov, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness493 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared02.fact902, fact386, fact388, fact390, Shared02.fact858, Shared02.fact914, Shared02.fact899, Shared02.fact815, Shared02.fact889, Shared02.fact820, Shared02.fact827, Shared02.fact848, Shared01.fact1598, Shared02.fact877, Shared01.fact1599, Shared02.fact835, fact707, fact405, fact708, Shared02.fact854, Shared02.fact871, Shared02.fact894, Shared02.fact824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises493 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  Core.mk_realises 3799296 (dec_false Shared02.fact902) (dec_false fact386) (dec_false fact388) (dec_false fact390) (dec_false Shared02.fact858) (dec_false Shared02.fact914) (dec_false Shared02.fact899) (dec_false Shared02.fact815) (dec_true Shared02.fact889) (dec_false Shared02.fact820) (dec_false Shared02.fact827) (dec_true Shared02.fact848) (dec_true Shared01.fact1598) (dec_true Shared02.fact877) (dec_true Shared01.fact1599) (dec_true Shared02.fact835) (dec_true fact707) (dec_false fact405) (dec_false fact708) (dec_true Shared02.fact854) (dec_true Shared02.fact871) (dec_true Shared02.fact894) (dec_false Shared02.fact824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow493 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact908, realises493⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact168, Shared03.fact173, Shared03.fact151, Shared03.fact174, Shared03.fact144, Shared03.fact176, Shared03.fact164, Shared03.fact107, Shared03.fact157, Shared03.fact111, Shared03.fact114, Shared03.fact132, Shared03.fact122, fact709, Shared03.fact125, Shared03.fact117, Shared03.fact154, Shared03.fact177, Shared03.fact147, Shared03.fact138, Shared03.fact149, Shared03.fact160, Shared03.fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true Shared03.fact168) (dec_false Shared03.fact173) (dec_false Shared03.fact151) (dec_false Shared03.fact174) (dec_true Shared03.fact144) (dec_false Shared03.fact176) (dec_false Shared03.fact164) (dec_false Shared03.fact107) (dec_false Shared03.fact157) (dec_false Shared03.fact111) (dec_false Shared03.fact114) (dec_true Shared03.fact132) (dec_true Shared03.fact122) (dec_true fact709) (dec_false Shared03.fact125) (dec_false Shared03.fact117) (dec_false Shared03.fact154) (dec_false Shared03.fact177) (dec_false Shared03.fact147) (dec_false Shared03.fact138) (dec_false Shared03.fact149) (dec_false Shared03.fact160) (dec_true Shared03.fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact172, realises542⟩
-- 11001000000111000000001: sum(torus, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness543 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises543 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  Core.mk_realises 4208659 (dec_true fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_true fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow543 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact733, realises543⟩
-- 10000000000101100000001: sum(thomas-plank, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness553 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact757⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises553 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  Core.mk_realises 4220929 (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_false fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact757)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow553 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact758, realises553⟩
-- 10001110000101100000001: product(thomas-plank, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness558 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact759, fact761, fact762, fact763, fact765, fact768, fact770, fact772, fact774, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact790, fact791, fact792, fact793⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises558 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  Core.mk_realises 4221041 (dec_true fact759) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact765) (dec_true fact768) (dec_true fact770) (dec_false fact772) (dec_false fact774) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow558 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact794, realises558⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact795, fact796, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact795) (dec_true fact796) (dec_false fact798) (dec_false fact799) (dec_true fact800) (dec_true fact801) (dec_true fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_true fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact819, realises559⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨Shared02.fact1949, Shared02.fact1957, Shared02.fact1945, fact820, Shared02.fact1943, Shared02.fact1960, fact821, fact822, fact823, fact824, fact825, fact826, Shared02.fact1930, fact827, fact828, Shared02.fact1927, fact829, fact830, fact831, Shared02.fact1936, fact832, fact833, Shared02.fact1921⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true Shared02.fact1949) (dec_true Shared02.fact1957) (dec_false Shared02.fact1945) (dec_false fact820) (dec_true Shared02.fact1943) (dec_true Shared02.fact1960) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true Shared02.fact1930) (dec_false fact827) (dec_false fact828) (dec_true Shared02.fact1927) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false Shared02.fact1936) (dec_false fact832) (dec_false fact833) (dec_true Shared02.fact1921)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, Shared02.fact1955, realises604⟩
-- 00000000000111010000001: sum(torus, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness622 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises622 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  Core.mk_realises 4241408 (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_true fact846) (dec_true fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow622 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact857, realises622⟩
-- 10000000000111010000001: closed-extension(sum(torus, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness623 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact858, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises623 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  Core.mk_realises 4241409 (dec_true fact858) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_true fact872) (dec_true fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow623 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact883, realises623⟩
-- 00001000000111010000001: sum(torus, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness624 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises624 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  Core.mk_realises 4241424 (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_true fact896) (dec_true fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow624 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact907, realises624⟩
-- 11001000000111010000001: sum(torus, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness626 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) := ⟨fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises626 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  Core.mk_realises 4241427 (dec_true fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_true fact920) (dec_true fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow626 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℝ)), inferInstance, fact931, realises626⟩
-- 00001110000111010000001: sum(torus, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness627 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises627 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  Core.mk_realises 4241520 (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_true fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_true fact944) (dec_true fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow627 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact955, realises627⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact972, fact974, fact975, fact977, fact978, fact979, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_true fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact972) (dec_false fact974) (dec_false fact975) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact982, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_true fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_true fact995) (dec_true fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1006, realises653⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨fact29, fact28, fact766, fact27, fact764, fact767, fact769, fact771, fact773, fact776, fact775, fact44, fact48, fact43, fact53, fact971, fact973, fact52, fact976, fact789, fact60, fact62, fact756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true fact29) (dec_true fact28) (dec_true fact766) (dec_true fact27) (dec_true fact764) (dec_true fact767) (dec_true fact769) (dec_false fact771) (dec_false fact773) (dec_false fact776) (dec_false fact775) (dec_true fact44) (dec_false fact48) (dec_true fact43) (dec_true fact53) (dec_true fact971) (dec_false fact973) (dec_true fact52) (dec_false fact976) (dec_false fact789) (dec_false fact60) (dec_false fact62) (dec_true fact756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, fact66, realises671⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1007, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact1007) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1032, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact1033, fact1034, fact1035, fact1036, Shared01.fact1224, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, Shared01.fact1218, fact203, fact205, fact207, fact209, fact211, fact1043, fact1044, Shared01.fact1221, Shared01.fact1227, Shared01.fact1228, fact1045⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true Shared01.fact1224) (dec_true fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true Shared01.fact1218) (dec_false fact203) (dec_true fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact1043) (dec_false fact1044) (dec_false Shared01.fact1221) (dec_true Shared01.fact1227) (dec_false Shared01.fact1228) (dec_true fact1045)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, Shared01.fact1230, realises762⟩
-- 10000000000111000000101: sum(torus, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness769 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact1881, Shared03.fact1887, fact1046, fact1047, Shared03.fact1873, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, Shared03.fact1871, Shared03.fact1868, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, Shared03.fact1872, Shared03.fact1876, Shared03.fact1877, Shared03.fact1866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises769 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  Core.mk_realises 5257217 (dec_true Shared03.fact1881) (dec_false Shared03.fact1887) (dec_false fact1046) (dec_false fact1047) (dec_false Shared03.fact1873) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true Shared03.fact1871) (dec_true Shared03.fact1868) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false Shared03.fact1872) (dec_true Shared03.fact1876) (dec_false Shared03.fact1877) (dec_true Shared03.fact1866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow769 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared03.fact1886, realises769⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_true fact1073) (dec_true fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1083, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact252, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact260, Shared03.fact1776, fact263, fact222, fact224, fact267, fact227, fact270, Shared03.fact1769, fact273, fact1090, fact1091, fact277, Shared03.fact1773, Shared03.fact1779, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact252) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_true fact1089) (dec_false fact260) (dec_true Shared03.fact1776) (dec_false fact263) (dec_false fact222) (dec_true fact224) (dec_false fact267) (dec_true fact227) (dec_true fact270) (dec_false Shared03.fact1769) (dec_false fact273) (dec_false fact1090) (dec_false fact1091) (dec_false fact277) (dec_true Shared03.fact1773) (dec_false Shared03.fact1779) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared03.fact1783, realises788⟩
-- 00000000000111010000101: sum(torus, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness837 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises837 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  Core.mk_realises 5289984 (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_true fact1105) (dec_true fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_true fact1115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow837 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1116, realises837⟩
-- 10000000000111010000101: sum(torus, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness838 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises838 : Core.studyRow ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  Core.mk_realises 5289985 (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_true fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow838 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1140, realises838⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_false fact1153) (dec_true fact1154) (dec_true fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_false fact1162) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1164, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared03.fact1430, Shared03.fact1433, Shared03.fact1424, Shared03.fact1435, fact1165, fact1166, fact1167, Shared03.fact1403, Shared03.fact1428, Shared03.fact1406, Shared03.fact1409, Shared03.fact1415, Shared03.fact1410, Shared03.fact1425, fact1168, fact1169, Shared03.fact1426, Shared03.fact1439, Shared03.fact1417, Shared03.fact1416, Shared03.fact1421, Shared03.fact1429, Shared03.fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared03.fact1430) (dec_false Shared03.fact1433) (dec_false Shared03.fact1424) (dec_false Shared03.fact1435) (dec_true fact1165) (dec_true fact1166) (dec_true fact1167) (dec_false Shared03.fact1403) (dec_true Shared03.fact1428) (dec_false Shared03.fact1406) (dec_false Shared03.fact1409) (dec_true Shared03.fact1415) (dec_false Shared03.fact1410) (dec_true Shared03.fact1425) (dec_true fact1168) (dec_true fact1169) (dec_false Shared03.fact1426) (dec_false Shared03.fact1439) (dec_false Shared03.fact1417) (dec_false Shared03.fact1416) (dec_true Shared03.fact1421) (dec_false Shared03.fact1429) (dec_true Shared03.fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact1431, realises856⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact338, Shared00.fact342, Shared00.fact319, Shared00.fact343, Shared00.fact309, Shared00.fact346, Shared00.fact334, Shared00.fact275, Shared00.fact325, Shared00.fact277, Shared00.fact283, Shared00.fact300, Shared00.fact291, fact1170, Shared00.fact293, Shared00.fact286, Shared00.fact322, Shared00.fact347, Shared00.fact312, Shared00.fact306, Shared00.fact317, Shared00.fact329, Shared00.fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true Shared00.fact338) (dec_false Shared00.fact342) (dec_false Shared00.fact319) (dec_false Shared00.fact343) (dec_false Shared00.fact309) (dec_false Shared00.fact346) (dec_false Shared00.fact334) (dec_false Shared00.fact275) (dec_false Shared00.fact325) (dec_false Shared00.fact277) (dec_false Shared00.fact283) (dec_true Shared00.fact300) (dec_true Shared00.fact291) (dec_true fact1170) (dec_false Shared00.fact293) (dec_false Shared00.fact286) (dec_false Shared00.fact322) (dec_false Shared00.fact347) (dec_false Shared00.fact312) (dec_false Shared00.fact306) (dec_true Shared00.fact317) (dec_true Shared00.fact329) (dec_true Shared00.fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared00.fact341, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact391, Shared02.fact397, Shared02.fact375, Shared02.fact398, Shared02.fact357, Shared02.fact401, Shared02.fact388, Shared02.fact312, Shared02.fact382, Shared02.fact321, Shared02.fact325, Shared02.fact345, Shared02.fact333, fact1171, Shared02.fact336, Shared02.fact328, Shared02.fact378, Shared02.fact402, Shared02.fact363, Shared02.fact351, Shared02.fact372, Shared02.fact385, Shared02.fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false Shared02.fact391) (dec_false Shared02.fact397) (dec_false Shared02.fact375) (dec_false Shared02.fact398) (dec_true Shared02.fact357) (dec_false Shared02.fact401) (dec_false Shared02.fact388) (dec_false Shared02.fact312) (dec_false Shared02.fact382) (dec_false Shared02.fact321) (dec_false Shared02.fact325) (dec_true Shared02.fact345) (dec_true Shared02.fact333) (dec_true fact1171) (dec_false Shared02.fact336) (dec_false Shared02.fact328) (dec_false Shared02.fact378) (dec_false Shared02.fact402) (dec_false Shared02.fact363) (dec_false Shared02.fact351) (dec_true Shared02.fact372) (dec_true Shared02.fact385) (dec_true Shared02.fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared02.fact396, realises917⟩
-- 10001000000111000000111: closed-extension(sum(torus, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness918 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1172, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises918 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  Core.mk_realises 7354385 (dec_true fact1172) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_true fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow918 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1196, realises918⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared02.fact1365, Shared02.fact1367, Shared02.fact1357, Shared02.fact1368, Shared02.fact1354, Shared02.fact1370, Shared02.fact1364, Shared02.fact1341, Shared02.fact1361, Shared02.fact1343, Shared02.fact1348, Shared02.fact1352, Shared02.fact1350, Shared02.fact1358, Shared02.fact1351, Shared02.fact1349, Shared02.fact1359, Shared02.fact1371, Shared02.fact1355, Shared02.fact1353, Shared02.fact1356, Shared02.fact1362, Shared02.fact1345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared02.fact1365) (dec_false Shared02.fact1367) (dec_false Shared02.fact1357) (dec_false Shared02.fact1368) (dec_true Shared02.fact1354) (dec_true Shared02.fact1370) (dec_true Shared02.fact1364) (dec_false Shared02.fact1341) (dec_false Shared02.fact1361) (dec_false Shared02.fact1343) (dec_false Shared02.fact1348) (dec_true Shared02.fact1352) (dec_true Shared02.fact1350) (dec_true Shared02.fact1358) (dec_false Shared02.fact1351) (dec_false Shared02.fact1349) (dec_false Shared02.fact1359) (dec_false Shared02.fact1371) (dec_false Shared02.fact1355) (dec_false Shared02.fact1353) (dec_true Shared02.fact1356) (dec_true Shared02.fact1362) (dec_true Shared02.fact1345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact1366, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1217, fact1218, fact1219, fact1220, fact1221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_true fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_true fact1220) (dec_true fact1221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1222, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared03.fact165, Shared03.fact139, Shared02.fact2018, Shared02.fact2019, Shared03.fact140, Shared02.fact1369, Shared02.fact1363, Shared03.fact1176, Shared03.fact1195, Shared03.fact1175, Shared03.fact1180, Shared03.fact127, Shared03.fact118, Shared03.fact126, Shared03.fact123, Shared03.fact115, Shared03.fact152, Shared02.fact2020, fact1216, Shared03.fact136, Shared03.fact1190, Shared03.fact1189, Shared02.fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared03.fact165) (dec_true Shared03.fact139) (dec_false Shared02.fact2018) (dec_false Shared02.fact2019) (dec_true Shared03.fact140) (dec_true Shared02.fact1369) (dec_true Shared02.fact1363) (dec_false Shared03.fact1176) (dec_false Shared03.fact1195) (dec_false Shared03.fact1175) (dec_false Shared03.fact1180) (dec_true Shared03.fact127) (dec_true Shared03.fact118) (dec_true Shared03.fact126) (dec_false Shared03.fact123) (dec_false Shared03.fact115) (dec_false Shared03.fact152) (dec_false Shared02.fact2020) (dec_false fact1216) (dec_false Shared03.fact136) (dec_true Shared03.fact1190) (dec_true Shared03.fact1189) (dec_true Shared02.fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared03.fact169, realises921⟩
-- 10000000000111010000111: sum(torus, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness979 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises979 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  Core.mk_realises 7387137 (dec_true fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_true fact1235) (dec_true fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_true fact1244) (dec_true fact1245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow979 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1246, realises979⟩
-- 00001000000111010000111: closed-extension(sum(torus, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness980 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1247, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises980 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  Core.mk_realises 7387152 (dec_false fact1247) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_true fact1260) (dec_true fact1261) (dec_false fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_true fact1269) (dec_true fact1270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow980 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1271, realises980⟩
-- 10001000000111010000111: closed-extension(sum(torus, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness981 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1272, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises981 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  Core.mk_realises 7387153 (dec_true fact1272) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_true fact1285) (dec_true fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow981 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1296, realises981⟩
-- 00001110000111010000111: sum(torus, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness982 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises982 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  Core.mk_realises 7387248 (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_true fact1309) (dec_true fact1310) (dec_false fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow982 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1320, realises982⟩
-- 00000000000101100001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1028 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1321, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1028 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  Core.mk_realises 7890944 (dec_false fact1321) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_true fact1333) (dec_false fact1334) (dec_true fact1335) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_true fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1028 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1345, realises1028⟩
-- 10000000000101100001111: closed-extension(sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1029 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1346, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1029 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  Core.mk_realises 7890945 (dec_true fact1346) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1029 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1371, realises1029⟩
-- 00001110000101100001111: sum(khalimsky-line, product(two-limit-sequence, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1032 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1374, fact1375, fact1376, fact1377, fact1379, fact1381, fact1383, fact1385, fact1387, fact1389, fact1391, fact1393, fact1394, fact1396, fact1398, fact1400, fact1401, fact1402, fact1403, fact1405, fact1407, fact1409, fact1411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1032 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  Core.mk_realises 7891056 (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1379) (dec_true fact1381) (dec_true fact1383) (dec_false fact1385) (dec_false fact1387) (dec_false fact1389) (dec_false fact1391) (dec_true fact1393) (dec_false fact1394) (dec_true fact1396) (dec_true fact1398) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1405) (dec_true fact1407) (dec_true fact1409) (dec_true fact1411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1032 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1413, realises1032⟩
-- 10001110000101100001111: sum(khalimsky-line, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1033 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1033 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  Core.mk_realises 7891057 (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_true fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435) (dec_true fact1436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1033 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1437, realises1033⟩
-- 00000000100101100001111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1035 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, Shared02.fact2001, fact1446, Shared02.fact1987, Shared02.fact1993, Shared02.fact1991, Shared02.fact1999, fact1447, Shared02.fact1989, fact1448, fact1449, fact1450, Shared02.fact1995, Shared02.fact1997, Shared02.fact2003, Shared02.fact1986⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1035 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  Core.mk_realises 7891200 (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true Shared02.fact2001) (dec_false fact1446) (dec_false Shared02.fact1987) (dec_true Shared02.fact1993) (dec_false Shared02.fact1991) (dec_true Shared02.fact1999) (dec_true fact1447) (dec_false Shared02.fact1989) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true Shared02.fact1995) (dec_true Shared02.fact1997) (dec_true Shared02.fact2003) (dec_true Shared02.fact1986)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1035 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, Shared02.fact2005, realises1035⟩
-- 00001110100101100001111: sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1036 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact646, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact654, Shared03.fact1657, fact656, Shared03.fact1642, Shared03.fact1648, Shared03.fact1646, Shared03.fact1655, fact658, Shared03.fact1644, fact660, fact1457, fact1458, Shared03.fact1651, Shared03.fact1653, Shared03.fact1659, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1036 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  Core.mk_realises 7891312 (dec_false fact646) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_true fact1456) (dec_false fact654) (dec_true Shared03.fact1657) (dec_false fact656) (dec_false Shared03.fact1642) (dec_true Shared03.fact1648) (dec_false Shared03.fact1646) (dec_true Shared03.fact1655) (dec_true fact658) (dec_false Shared03.fact1644) (dec_false fact660) (dec_false fact1457) (dec_false fact1458) (dec_true Shared03.fact1651) (dec_true Shared03.fact1653) (dec_true Shared03.fact1659) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1036 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared03.fact1661, realises1036⟩
-- 10001000000111100001111: closed-extension(sum(cofinite-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1046 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1460, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1046 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  Core.mk_realises 7895057 (dec_true fact1460) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1046 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1485, realises1046⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1373, fact1486, fact1487, fact1488, fact1378, fact1380, fact1382, fact1384, fact1386, fact1388, fact1390, fact1392, fact1489, fact1395, fact1397, fact1399, fact1490, fact1491, fact1492, fact1404, fact1406, fact1408, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false fact1373) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1378) (dec_true fact1380) (dec_true fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1388) (dec_false fact1390) (dec_true fact1392) (dec_true fact1489) (dec_true fact1395) (dec_true fact1397) (dec_false fact1399) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1404) (dec_true fact1406) (dec_true fact1408) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1412, realises1047⟩
-- 10001110000111100001111: open-extension(two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1048 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) := ⟨fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1048 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  Core.mk_realises 7895153 (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1048 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)), inferInstance, fact1518, realises1048⟩
-- 11001110000111100001111: two-limit-sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1049 : (TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence) ∧ (T1Space TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(T2Space TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence) ∧ (CompactSpace TopologyByExample.TwoLimitSequence) ∧ (LocallyCompactSpace TopologyByExample.TwoLimitSequence) ∧ (PrespectralSpace TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(Finite TopologyByExample.TwoLimitSequence)) ∧ (Countable TopologyByExample.TwoLimitSequence) ∧ (FirstCountableTopology TopologyByExample.TwoLimitSequence) ∧ (SecondCountableTopology TopologyByExample.TwoLimitSequence) ∧ (BaireSpace TopologyByExample.TwoLimitSequence) := ⟨Shared03.fact1891, Shared03.fact1297, Shared03.fact1896, Shared03.fact1900, Shared03.fact1895, Shared03.fact1902, Shared03.fact1899, Shared03.fact1890, Shared03.fact1898, Shared03.fact1893, Shared03.fact1892, Shared03.fact1271, Shared03.fact1264, Shared03.fact1270, Shared03.fact1269, Shared03.fact1894, Shared03.fact1897, Shared03.fact1903, fact1512, Shared03.fact1276, Shared03.fact1287, Shared03.fact1275, Shared03.fact1260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1049 : Core.studyRow (TopologyByExample.TwoLimitSequence) = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  Core.mk_realises 7895155 (dec_true Shared03.fact1891) (dec_true Shared03.fact1297) (dec_false Shared03.fact1896) (dec_false Shared03.fact1900) (dec_true Shared03.fact1895) (dec_true Shared03.fact1902) (dec_true Shared03.fact1899) (dec_false Shared03.fact1890) (dec_false Shared03.fact1898) (dec_false Shared03.fact1893) (dec_false Shared03.fact1892) (dec_true Shared03.fact1271) (dec_true Shared03.fact1264) (dec_true Shared03.fact1270) (dec_true Shared03.fact1269) (dec_false Shared03.fact1894) (dec_false Shared03.fact1897) (dec_false Shared03.fact1903) (dec_false fact1512) (dec_true Shared03.fact1276) (dec_true Shared03.fact1287) (dec_true Shared03.fact1275) (dec_true Shared03.fact1260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1049 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoLimitSequence), inferInstance, Shared03.fact1298, realises1049⟩
-- 00000000100111100001111: sum(poset-two-zeros, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1050 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, Shared01.fact1729, fact1527, Shared01.fact1716, Shared01.fact1721, Shared01.fact1719, Shared01.fact1727, fact1528, Shared01.fact1717, fact1529, fact1530, fact1531, Shared01.fact1723, Shared01.fact1725, Shared01.fact1731, Shared01.fact1714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1050 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  Core.mk_realises 7895296 (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true Shared01.fact1729) (dec_false fact1527) (dec_false Shared01.fact1716) (dec_true Shared01.fact1721) (dec_true Shared01.fact1719) (dec_true Shared01.fact1727) (dec_true fact1528) (dec_false Shared01.fact1717) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true Shared01.fact1723) (dec_true Shared01.fact1725) (dec_true Shared01.fact1731) (dec_true Shared01.fact1714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1050 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared01.fact1733, realises1050⟩
-- 00001110100111100001111: sum(poset-two-zeros, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1051 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, Shared02.fact1801, fact1540, fact419, fact421, fact1541, fact424, fact1542, Shared02.fact1799, fact1543, fact1544, fact1545, fact1546, Shared02.fact1800, Shared02.fact1803, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1051 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  Core.mk_realises 7895408 (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_false fact1539) (dec_true Shared02.fact1801) (dec_false fact1540) (dec_false fact419) (dec_true fact421) (dec_true fact1541) (dec_true fact424) (dec_true fact1542) (dec_false Shared02.fact1799) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true Shared02.fact1800) (dec_true Shared02.fact1803) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1051 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact1804, realises1051⟩
-- 00000000100101110001111: sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1077 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, Shared00.fact1507, fact1556, Shared00.fact1485, Shared00.fact1497, Shared00.fact1490, Shared00.fact1504, fact1557, Shared00.fact1489, fact1558, fact1559, fact1560, Shared00.fact1500, Shared00.fact1502, Shared00.fact1509, Shared00.fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1077 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  Core.mk_realises 7923968 (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true Shared00.fact1507) (dec_false fact1556) (dec_false Shared00.fact1485) (dec_true Shared00.fact1497) (dec_false Shared00.fact1490) (dec_true Shared00.fact1504) (dec_true fact1557) (dec_true Shared00.fact1489) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_true Shared00.fact1500) (dec_true Shared00.fact1502) (dec_true Shared00.fact1509) (dec_true Shared00.fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1077 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared00.fact1511, realises1077⟩
-- 00001110100101110001111: sum(khalimsky-line, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1078 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared02.fact1622, Shared02.fact1628, Shared02.fact1617, Shared02.fact1633, fact1561, fact1562, fact1563, Shared02.fact1600, Shared02.fact1620, Shared02.fact1601, Shared02.fact1605, Shared02.fact1609, Shared02.fact1606, Shared02.fact1618, Shared02.fact1608, fact1564, Shared02.fact1619, Shared02.fact1634, Shared02.fact1610, fact1565, Shared02.fact1611, Shared02.fact1621, Shared02.fact1604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1078 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  Core.mk_realises 7924080 (dec_false Shared02.fact1622) (dec_false Shared02.fact1628) (dec_false Shared02.fact1617) (dec_false Shared02.fact1633) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_false Shared02.fact1600) (dec_true Shared02.fact1620) (dec_false Shared02.fact1601) (dec_false Shared02.fact1605) (dec_true Shared02.fact1609) (dec_false Shared02.fact1606) (dec_true Shared02.fact1618) (dec_true Shared02.fact1608) (dec_true fact1564) (dec_false Shared02.fact1619) (dec_false Shared02.fact1634) (dec_false Shared02.fact1610) (dec_true fact1565) (dec_true Shared02.fact1611) (dec_true Shared02.fact1621) (dec_true Shared02.fact1604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1078 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact1623, realises1078⟩
-- 00000000100111110001111: open-extension(sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1091 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1566, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1091 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  Core.mk_realises 7928064 (dec_false fact1566) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1091 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1590, realises1091⟩
-- 00001110100111110001111: open-extension(sum(khalimsky-line, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1092 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1591, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1092 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  Core.mk_realises 7928176 (dec_false fact1591) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_false fact1599) (dec_true fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_true fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1092 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1615, realises1092⟩
-- 00000000100111111001111: sum(two-chains-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1104 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared02.fact1978, Shared02.fact1980, Shared02.fact1973, Shared02.fact1981, Shared03.fact1801, Shared03.fact1820, Shared03.fact1814, Shared02.fact1961, Shared03.fact1810, Shared02.fact1962, Shared02.fact1964, Shared02.fact1968, Shared02.fact1966, Shared02.fact1974, Shared02.fact1967, Shared03.fact1799, fact1616, Shared02.fact1983, Shared02.fact1971, Shared02.fact1969, Shared03.fact1806, Shared02.fact1976, Shared03.fact1792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1104 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  Core.mk_realises 7993600 (dec_false Shared02.fact1978) (dec_false Shared02.fact1980) (dec_false Shared02.fact1973) (dec_false Shared02.fact1981) (dec_false Shared03.fact1801) (dec_false Shared03.fact1820) (dec_false Shared03.fact1814) (dec_false Shared02.fact1961) (dec_true Shared03.fact1810) (dec_false Shared02.fact1962) (dec_false Shared02.fact1964) (dec_true Shared02.fact1968) (dec_true Shared02.fact1966) (dec_true Shared02.fact1974) (dec_true Shared02.fact1967) (dec_true Shared03.fact1799) (dec_true fact1616) (dec_false Shared02.fact1983) (dec_false Shared02.fact1971) (dec_true Shared02.fact1969) (dec_true Shared03.fact1806) (dec_true Shared02.fact1976) (dec_true Shared03.fact1792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared03.fact1818, realises1104⟩
-- 00001110100111111001111: two-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1105 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoChainsTopScottSpace)) ∧ (Countable TopologyByExample.TwoChainsTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (BaireSpace TopologyByExample.TwoChainsTopScottSpace) := ⟨Shared03.fact1401, Shared03.fact1432, Shared03.fact1423, Shared03.fact1434, Shared02.fact2021, Shared02.fact1156, Shared02.fact1155, Shared03.fact1402, Shared03.fact1427, Shared03.fact1405, Shared03.fact1404, Shared03.fact1414, Shared02.fact1161, Shared03.fact1413, Shared03.fact1412, Shared03.fact1455, Shared03.fact1411, Shared03.fact1438, Shared03.fact1422, Shared03.fact1650, Shared03.fact1420, Shared03.fact1419, Shared03.fact1407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1105 : Core.studyRow (TopologyByExample.TwoChainsTopScottSpace) = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  Core.mk_realises 7993712 (dec_false Shared03.fact1401) (dec_false Shared03.fact1432) (dec_false Shared03.fact1423) (dec_false Shared03.fact1434) (dec_true Shared02.fact2021) (dec_true Shared02.fact1156) (dec_true Shared02.fact1155) (dec_false Shared03.fact1402) (dec_true Shared03.fact1427) (dec_false Shared03.fact1405) (dec_false Shared03.fact1404) (dec_true Shared03.fact1414) (dec_true Shared02.fact1161) (dec_true Shared03.fact1413) (dec_true Shared03.fact1412) (dec_true Shared03.fact1455) (dec_true Shared03.fact1411) (dec_false Shared03.fact1438) (dec_false Shared03.fact1422) (dec_true Shared03.fact1650) (dec_true Shared03.fact1420) (dec_true Shared03.fact1419) (dec_true Shared03.fact1407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoChainsTopScottSpace), inferInstance, Shared03.fact1400, realises1105⟩
-- 11001000000111100001001: sum(alexandroff-duplicate(almost-disjoint-noetherian-nat), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1230 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1230 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4749331 : Nat).testBit i.val) :=
  Core.mk_realises 4749331 (dec_true fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1640, realises1230⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
