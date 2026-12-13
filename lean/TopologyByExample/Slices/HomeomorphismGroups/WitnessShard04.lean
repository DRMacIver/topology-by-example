/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.DuncanSpace
import TopologyByExample.Spaces.IncidenceActions
import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.MetricFan
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RightOrderTopologies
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 04 for explicit study spaces.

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private noncomputable abbrev spIJSQOU3SPTHN := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)
private noncomputable abbrev spRS2SI3FW32HM := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev spADGBORCD6JT4 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic
private noncomputable abbrev spTPKERFJLM7MT := (CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev sp53ZHJNAEDUSS := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev spL6JUDHWQTIFD := (CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)
private noncomputable abbrev spPT3UXWYZGI3N := (CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev spYK3AMBLFGF3I := (TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)
private noncomputable abbrev spRNLFKX4C22JW := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev spVOCBQYGPFRPF := (Unit) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev spS3B6USR7H22Q := (ℕ → ℕ) ⊕ (CofiniteTopology ℕ)
private theorem factZJ3KCVIMI5A5 : ¬(TopologyByExample.CompactOpenHomeoGroup (spRNLFKX4C22JW)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem factQ4EWCHLCQ4ID : ¬(TopologyByExample.RigidSpace (spRNLFKX4C22JW)) :=
  propLogicBTI3WTX5LYSO _ _ factZJ3KCVIMI5A5 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (spRNLFKX4C22JW)))
private theorem factC2BPIIS45OVR : ¬(TopologyByExample.TorsionHomeomorphismGroup (spRNLFKX4C22JW)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
private theorem factFSTRYZSOKFV3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRNLFKX4C22JW)) :=
  propLogicHSOW4744KAQM _ _ factC2BPIIS45OVR (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spRNLFKX4C22JW)))
private theorem factZ26URVAG4XPB : ¬(Countable (spRNLFKX4C22JW)) :=
  propLogicHSOW4744KAQM _ _ Shared00.factBQHIZV2HQA2B (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spRNLFKX4C22JW)))
private theorem factCV6FEQQFH7XX : ¬(TopologyByExample.CountableHomeomorphismGroup (spRNLFKX4C22JW)) :=
  propLogic7P4VMALEVM6E _ _ _ Shared00.factC6Y36MNIEWSJ factZ26URVAG4XPB (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (spRNLFKX4C22JW)))
private theorem factJYDSO5MIHKXQ : ¬(DiscreteTopology (spRNLFKX4C22JW)) :=
  propLogicBTI3WTX5LYSO _ _ factZJ3KCVIMI5A5 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (spRNLFKX4C22JW)))
private theorem fact7M6WHVJJ2HWS : ¬(TopologyByExample.AbelianHomeomorphismGroup (spRNLFKX4C22JW)) :=
  propLogicZYMMWGFEU2BH _ _ _ _ Shared00.factW7LCEOYD2LWT Shared00.factIW6MV2RDQ7H2 factJYDSO5MIHKXQ (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (spRNLFKX4C22JW)))
private theorem factV6U5BEPJNLIO : ¬(TopologyByExample.UniquelyHomogeneousSpace (spRNLFKX4C22JW)) :=
  propLogicA4B4UX3NDY6X _ _ _ _ Shared00.factW7LCEOYD2LWT Shared00.factIW6MV2RDQ7H2 factJYDSO5MIHKXQ (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (spRNLFKX4C22JW)))
private theorem factZUEKFHXYPUUG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRNLFKX4C22JW)) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factIW6MV2RDQ7H2 Shared00.fact5UOXRVU5EYUJ (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (spRNLFKX4C22JW)))
private theorem factGCGCAKY2SAHU : ¬(TopologyByExample.CoverGames.SigmaRelative (spRNLFKX4C22JW)) :=
  have h20 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h20
  (by
    let X := ℝ
    let h_uncountable := h20
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
private theorem factFY2PW5VHG3HH : ¬(SigmaCompactSpace (spRNLFKX4C22JW)) :=
  propLogicHSOW4744KAQM _ _ factGCGCAKY2SAHU (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (spRNLFKX4C22JW)))
private theorem fact3OMUMSVLVNQ6 : ¬(CompactSpace (spRNLFKX4C22JW)) :=
  propLogicHSOW4744KAQM _ _ factFY2PW5VHG3HH (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (spRNLFKX4C22JW)))
private theorem factQQZHKUY5Y6UV : TopologyByExample.RadialMore.SigmaConnected (spRNLFKX4C22JW) :=
  have h25 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h25
  (by
    let X := ℝ
    let h_uncountable := h25
    exact (TopologyByExample.RadialMore.cocountable))
private theorem factPN7ZMUWOE37F : PreconnectedSpace (spRNLFKX4C22JW) :=
  propLogicOVQ5B3QYRHE2 _ _ factQQZHKUY5Y6UV (fun _ ↦ «conditional_rule.sigma-connected-implies-connected» (X := (spRNLFKX4C22JW)))
private theorem factA2EJOJKMBCYB : ¬(Finite (spRNLFKX4C22JW)) :=
  propLogicBTI3WTX5LYSO _ _ factZJ3KCVIMI5A5 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (spRNLFKX4C22JW)))
private theorem factTERJYEJXVODY : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
private theorem fact2CETAXIP6UJV : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factTERJYEJXVODY (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem factKVZYTG5BPQGT : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact2CETAXIP6UJV (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem factBW5AC2VPIGY2 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
private theorem fact3VXDTSFHJJO3 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem factPB6WJRHL67RS : T0Space (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3VXDTSFHJJO3 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
private theorem factJCEBDQ4ON5VU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
private theorem factX5TZ4XDJTGTY : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factJCEBDQ4ON5VU (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact7Y6QEM4YKDZP : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factBW5AC2VPIGY2 factPB6WJRHL67RS factX5TZ4XDJTGTY (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem factQJBOJONHV6PR : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
private theorem factRVO4HR4FUZVT : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
private theorem fact53V4EOXPKGVU : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.HasCofiniteTopology.canonical))
private theorem factIRMVLRGP4XHH : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ fact53V4EOXPKGVU (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem factQXSD6XP7ODFP : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
private theorem factCHNUI6Q3HAN3 : TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factQXSD6XP7ODFP (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem factS75TC3KILXIM : Countable (CofiniteTopology ℕ) :=
  have h47 : Countable ℕ := inferInstance
  let : Countable ℕ := h47
  (by
    let X := ℕ
    let h_countable := h47
    exact (TopologyByExample.CofiniteTopology.countable))
private theorem factEBXG6DDRI5HK : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factS75TC3KILXIM factTERJYEJXVODY (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem factJX7NETZE45DT : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factIRMVLRGP4XHH (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
private theorem factSEJJBNTGHRKK : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factBW5AC2VPIGY2 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
private theorem factRM37QVHJLTIX : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
private theorem factFJR63YRR3QDS : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h55 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h55
  (by
    let X := ℕ
    let h_infinite := h55
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
private theorem factRYBHJACXKJPP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogicNXLAYIACK4BU _ _ _ factPB6WJRHL67RS factFJR63YRR3QDS (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem factVBONXKV6KFI6 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem factX5L76W6PFZST : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h59 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h59
  (by
    let X := ℕ
    let h_infinite := h59
    exact (inferInstance))
private theorem factDDHX47JOJ4UB : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact5T36ETKX4NED : ¬(TopologyByExample.CountableEndomorphisms (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factTERJYEJXVODY (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem factW4LJLIGK3HRW : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact5T36ETKX4NED (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (CofiniteTopology ℕ)))
private theorem factHU4HGPS3VDLN : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factGSK2PYNYINPS Shared00.factF6UP5RU3TGNG (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem factQANR75IOUTVO : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogicHSOW4744KAQM _ _ factHU4HGPS3VDLN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem factBVCAF376336D : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ Shared00.factVUS2JXEP5C2Q Shared00.fact6J6AB4EJOSYN Shared00.factEP43X7FUS7WX (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem factPKHJJ4LDWLQK : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factHU4HGPS3VDLN (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem factDGPLKWEZ6A4Y : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factZKXEGNCDF6AW Shared00.factF6UP5RU3TGNG (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem factXOXX5TIJCIPT : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factPR4KETLXP3PA (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem factYK35SCATTFPN : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factXOXX5TIJCIPT (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact7QWKMJINWIVC : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factYK35SCATTFPN (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem factRJXQ4QXWT2GR : ¬(TopologyByExample.RigidSpace (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ factQ4EWCHLCQ4ID («conditional_rule.open-extension-rigid» (X := (spRNLFKX4C22JW)))
private theorem fact74EW664QFB4V : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ factFSTRYZSOKFV3 («conditional_rule.open-extension-finite-homeo» (X := (spRNLFKX4C22JW)))
private theorem factZEZA7JPJMKHL : ¬(TopologyByExample.CountableHomeomorphismGroup (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ factCV6FEQQFH7XX («conditional_rule.open-extension-countable-homeo» (X := (spRNLFKX4C22JW)))
private theorem factOBI5Z35CEISO : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ fact7M6WHVJJ2HWS («conditional_rule.open-extension-abelian-homeo» (X := (spRNLFKX4C22JW)))
private theorem factZ76TIKT2MVR6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ factC2BPIIS45OVR («conditional_rule.open-extension-torsion-homeo» (X := (spRNLFKX4C22JW)))
private theorem factHTJFVDJODHQK : ¬(TopologyByExample.CompactOpenHomeoGroup (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ factZJ3KCVIMI5A5 («conditional_rule.open-extension-compact-open-homeo-group» (X := (spRNLFKX4C22JW)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34TI6M2XTMHS : Nonempty (spRNLFKX4C22JW) := by
  have h96 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h96
  have h95 : Nonempty (spRNLFKX4C22JW) := (by
    let X := ℝ
    let h_uncountable := h96
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h95
private theorem factAE4PIKZQWJMR : ¬(TopologyByExample.HomogeneousSpace (sp53ZHJNAEDUSS)) :=
  have _h97 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (spRNLFKX4C22JW)))
private theorem factWZDXEPQLPVAC : T0Space (sp53ZHJNAEDUSS) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factIW6MV2RDQ7H2 («conditional_rule.open-extension-t0» (X := (spRNLFKX4C22JW)))
private theorem factRQXZIEOGRAMK : ¬(T1Space (sp53ZHJNAEDUSS)) :=
  have _h103 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (spRNLFKX4C22JW)))
private theorem factMOCB4DKMTWJ7 : ¬(TopologyByExample.BihomogeneousSpace (sp53ZHJNAEDUSS)) :=
  propLogicNXLAYIACK4BU _ _ _ factWZDXEPQLPVAC factRQXZIEOGRAMK (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp53ZHJNAEDUSS)))
private theorem factCRX3PCTMV6PP : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp53ZHJNAEDUSS)) :=
  propLogicBTI3WTX5LYSO _ _ factMOCB4DKMTWJ7 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp53ZHJNAEDUSS)))
private theorem factJFI3BDEVTFOT : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp53ZHJNAEDUSS)) :=
  propLogicBTI3WTX5LYSO _ _ factAE4PIKZQWJMR (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp53ZHJNAEDUSS)))
private theorem factYWGL7SMJVLAO : TopologyByExample.FinitelyManyOrbitsSpace (sp53ZHJNAEDUSS) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factM4ZBDAXZEQQY («conditional_rule.open-extension-finitely-many-orbits» (X := (spRNLFKX4C22JW)))
private theorem factBAYDQJFE5DEU : ¬(TopologyByExample.OpenOrbitsSpace (sp53ZHJNAEDUSS)) :=
  have _h113 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (spRNLFKX4C22JW)))
private theorem factXIVVV2JB7AHF : TopologyByExample.HomeomorphismFixedPointProperty (sp53ZHJNAEDUSS) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (spRNLFKX4C22JW)))
private theorem factAYX2XTMBAKFD : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp53ZHJNAEDUSS)) :=
  propLogicBTI3WTX5LYSO _ _ factBAYDQJFE5DEU (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp53ZHJNAEDUSS)))
private theorem fact2QEJVU7BJTEP : ¬(TopologicalSpace.SeparableSpace (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factBQHIZV2HQA2B («conditional_rule.open-extension-separable» (X := (spRNLFKX4C22JW)))
private theorem factAT75OXALHWHL : TopologyByExample.CountableDenseHomogeneousSpace (sp53ZHJNAEDUSS) :=
  propLogicCMPIRBUYC3IY _ _ fact2QEJVU7BJTEP (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp53ZHJNAEDUSS)) (h1 := h1))
private theorem factPOTBYTMWNWMA : ¬(CompletelyRegularSpace (sp53ZHJNAEDUSS)) :=
  have _h125 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (spRNLFKX4C22JW)))
private theorem factZTWPEEAF7CU5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp53ZHJNAEDUSS)) :=
  propLogicHSOW4744KAQM _ _ factPOTBYTMWNWMA (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp53ZHJNAEDUSS)))
private theorem factNP6M5ZSA6SRQ : ¬(T2Space (sp53ZHJNAEDUSS)) :=
  have _h129 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (spRNLFKX4C22JW)))
private theorem factMS7VF33GPDK6 : CompactSpace (sp53ZHJNAEDUSS) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (spRNLFKX4C22JW)))
private theorem factTVRS6PS6EXRA : PreconnectedSpace (sp53ZHJNAEDUSS) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (spRNLFKX4C22JW)))
private theorem factBYFXTDCA47FP : ¬(TopologicalSpace.MetrizableSpace (sp53ZHJNAEDUSS)) :=
  have _h136 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (spRNLFKX4C22JW)))
private theorem fact7HCPNNYAUWAL : ¬(DiscreteTopology (sp53ZHJNAEDUSS)) :=
  have _h139 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (spRNLFKX4C22JW)))
private theorem fact5POLFBFK34TA : ¬(Finite (sp53ZHJNAEDUSS)) :=
  propLogicNKU4AAMQSKQG _ _ factA2EJOJKMBCYB («conditional_rule.open-extension-finite» (X := (spRNLFKX4C22JW)))
private theorem factK3IOY2SET3PY : ¬(TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4)) :=
  have h146 : ∃ g : TopologyByExample.Spaces.Incidence.cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.cyclic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_nontorsion := h146
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX7TEKYH4K2AQ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)) := by
  have h147 : (TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)) → (TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4))
  have h144 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)) := propLogicHSOW4744KAQM (TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)) (TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4)) factK3IOY2SET3PY h147
  exact h144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBWGVHRON5B7C : ¬(TopologyByExample.RigidSpace (spADGBORCD6JT4)) := by
  have h148 : (TopologyByExample.RigidSpace (spADGBORCD6JT4)) → (TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.RigidSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4))
  have h143 : ¬(TopologyByExample.RigidSpace (spADGBORCD6JT4)) := propLogicBTI3WTX5LYSO (TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)) (TopologyByExample.RigidSpace (spADGBORCD6JT4)) factX7TEKYH4K2AQ h148
  exact h143
private theorem factIHIV632Q5MZX : Countable (spADGBORCD6JT4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
private theorem factLL35DEHZTFTT : TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ3MUY5C7AO6W : TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4) := by
  have h152 : (Countable (spADGBORCD6JT4)) → (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : Countable (spADGBORCD6JT4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4))
  have h149 : TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4) := propLogicB6XQEAJICZUX (Countable (spADGBORCD6JT4)) (TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4)) (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) factIHIV632Q5MZX factLL35DEHZTFTT h152
  exact h149
private theorem factRSB5F4PKFEQR : TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4) :=
  have h154 : ∀ a b : TopologyByExample.Spaces.Incidence.cyclic.G, a * b = b * a := TopologyByExample.Spaces.Incidence.cyclic_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_abelian := h154
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem factBFAJSVD6RVZV : TopologyByExample.CompactOpenHomeoGroup (spADGBORCD6JT4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPG5LN7LCIOAH : TopologyByExample.HomogeneousSpace (spADGBORCD6JT4) := by
  have h157 : (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.HomogeneousSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spADGBORCD6JT4))
  have h156 : TopologyByExample.HomogeneousSpace (spADGBORCD6JT4) := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace (spADGBORCD6JT4)) (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) factLL35DEHZTFTT h157
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDOZFBH5SYWP3 : ¬(TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) := by
  have h159 : (TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)) → (TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4))
  have h158 : ¬(TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)) (TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) (TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4)) factRSB5F4PKFEQR factK3IOY2SET3PY h159
  exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factERNIGQKM6TX6 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spADGBORCD6JT4)) := by
  have h161 : (TopologyByExample.StronglyTwoHomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4))
  have h160 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spADGBORCD6JT4)) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) (TopologyByExample.StronglyTwoHomogeneousSpace (spADGBORCD6JT4)) factDOZFBH5SYWP3 h161
  exact h160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3C6VSPF6PJ2Z : TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4) := by
  have h163 : (TopologyByExample.HomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.HomogeneousSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4))
  have h162 : TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4) := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4)) (TopologyByExample.HomogeneousSpace (spADGBORCD6JT4)) factPG5LN7LCIOAH h163
  exact h162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLO4LHCP6KMZP : TopologyByExample.OpenOrbitsSpace (spADGBORCD6JT4) := by
  have h165 : (TopologyByExample.HomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.OpenOrbitsSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.HomogeneousSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spADGBORCD6JT4))
  have h164 : TopologyByExample.OpenOrbitsSpace (spADGBORCD6JT4) := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace (spADGBORCD6JT4)) (TopologyByExample.OpenOrbitsSpace (spADGBORCD6JT4)) factPG5LN7LCIOAH h165
  exact h164
private theorem factDG6UUWIYCXRL : ¬(Finite (spADGBORCD6JT4)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factABU7OI5K7FUB : ¬(Subsingleton (spADGBORCD6JT4)) := by
  have h169 : (Subsingleton (spADGBORCD6JT4)) → (Finite (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : Subsingleton (spADGBORCD6JT4) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (spADGBORCD6JT4))
  have h167 : ¬(Subsingleton (spADGBORCD6JT4)) := propLogicBTI3WTX5LYSO (Finite (spADGBORCD6JT4)) (Subsingleton (spADGBORCD6JT4)) factDG6UUWIYCXRL h169
  exact h167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOV26A2HGMSMX : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spADGBORCD6JT4)) := by
  have h170 : (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.HomeomorphismFixedPointProperty (spADGBORCD6JT4)) → (Subsingleton (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spADGBORCD6JT4) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (spADGBORCD6JT4))
  have h166 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spADGBORCD6JT4)) := propLogicNDFIW4KYMVYV (TopologyByExample.HomeomorphismFixedPointProperty (spADGBORCD6JT4)) (Subsingleton (spADGBORCD6JT4)) (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) factLL35DEHZTFTT factABU7OI5K7FUB h170
  exact h166
private theorem factQISSNWEHKZKI : T1Space (spADGBORCD6JT4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7AAZFWDNTSB2 : T0Space (spADGBORCD6JT4) := by
  have h174 : (T1Space (spADGBORCD6JT4)) → (T0Space (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : T1Space (spADGBORCD6JT4) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (spADGBORCD6JT4))
  have h172 : T0Space (spADGBORCD6JT4) := propLogicOVQ5B3QYRHE2 (T0Space (spADGBORCD6JT4)) (T1Space (spADGBORCD6JT4)) factQISSNWEHKZKI h174
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD4IJRGLCIYQC : ¬(DiscreteTopology (spADGBORCD6JT4)) := by
  have h176 : (DiscreteTopology (spADGBORCD6JT4)) → (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)) → (Finite (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : DiscreteTopology (spADGBORCD6JT4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (spADGBORCD6JT4))
  have h175 : ¬(DiscreteTopology (spADGBORCD6JT4)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)) (DiscreteTopology (spADGBORCD6JT4)) (Finite (spADGBORCD6JT4)) factRSB5F4PKFEQR factDG6UUWIYCXRL h176
  exact h175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQW3RQH6CHUD7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spADGBORCD6JT4)) := by
  have h177 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spADGBORCD6JT4)) → (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)) → (T0Space (spADGBORCD6JT4)) → (DiscreteTopology (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spADGBORCD6JT4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4) := h2
    let : T0Space (spADGBORCD6JT4) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (spADGBORCD6JT4))
  have h171 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spADGBORCD6JT4)) := propLogicIJ26MKNSFQHJ (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)) (DiscreteTopology (spADGBORCD6JT4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spADGBORCD6JT4)) (T0Space (spADGBORCD6JT4)) factRSB5F4PKFEQR fact7AAZFWDNTSB2 factD4IJRGLCIYQC h177
  exact h171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6S5PEVKQVXTB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spADGBORCD6JT4)) := by
  have h179 : (Countable (spADGBORCD6JT4)) → (¬(DiscreteTopology (spADGBORCD6JT4))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : Countable (spADGBORCD6JT4) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spADGBORCD6JT4)))
  have h178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spADGBORCD6JT4)) := propLogicIILMPSK7RW6E (Countable (spADGBORCD6JT4)) (TopologyByExample.CountableDenseHomogeneousSpace (spADGBORCD6JT4)) (DiscreteTopology (spADGBORCD6JT4)) factIHIV632Q5MZX factD4IJRGLCIYQC h179
  exact h178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4K3XBZ73AM7H : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spADGBORCD6JT4)) := by
  have h181 : (TopologyByExample.AdmitsTopologicalGroupStructure (spADGBORCD6JT4)) → (TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spADGBORCD6JT4) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4))
  have h180 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spADGBORCD6JT4)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spADGBORCD6JT4)) (TopologyByExample.BihomogeneousSpace (spADGBORCD6JT4)) factDOZFBH5SYWP3 h181
  exact h180
private theorem fact356Q7KS6PE5H : TopologicalSpace.NoetherianSpace (spADGBORCD6JT4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZBQPSQ67WASF : ¬(TopologyByExample.KCSpace (spADGBORCD6JT4)) := by
  have h185 : (TopologicalSpace.NoetherianSpace (spADGBORCD6JT4)) → (TopologyByExample.KCSpace (spADGBORCD6JT4)) → (Finite (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spADGBORCD6JT4) := h1
    let : TopologyByExample.KCSpace (spADGBORCD6JT4) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (spADGBORCD6JT4))
  have h183 : ¬(TopologyByExample.KCSpace (spADGBORCD6JT4)) := propLogic7P4VMALEVM6E (Finite (spADGBORCD6JT4)) (TopologyByExample.KCSpace (spADGBORCD6JT4)) (TopologicalSpace.NoetherianSpace (spADGBORCD6JT4)) fact356Q7KS6PE5H factDG6UUWIYCXRL h185
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZUSULWBCUFTU : ¬(T2Space (spADGBORCD6JT4)) := by
  have h186 : (T2Space (spADGBORCD6JT4)) → (TopologyByExample.KCSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : T2Space (spADGBORCD6JT4) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (spADGBORCD6JT4))
  have h182 : ¬(T2Space (spADGBORCD6JT4)) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace (spADGBORCD6JT4)) (T2Space (spADGBORCD6JT4)) factZBQPSQ67WASF h186
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBAI4O5LMW2FX : CompactSpace (spADGBORCD6JT4) := by
  have h188 : (TopologicalSpace.NoetherianSpace (spADGBORCD6JT4)) → (CompactSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologicalSpace.NoetherianSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (spADGBORCD6JT4))
  have h187 : CompactSpace (spADGBORCD6JT4) := propLogicOVQ5B3QYRHE2 (CompactSpace (spADGBORCD6JT4)) (TopologicalSpace.NoetherianSpace (spADGBORCD6JT4)) fact356Q7KS6PE5H h188
  exact h187
private theorem factV7HXMA22J6QZ : PreirreducibleSpace (spADGBORCD6JT4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4HZLJRYIKPQM : TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4) := by
  have h192 : (PreirreducibleSpace (spADGBORCD6JT4)) → (TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : PreirreducibleSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4))
  have h190 : TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spADGBORCD6JT4)) (TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4)) factV7HXMA22J6QZ h192
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMNLQZM4PGABL : PreconnectedSpace (spADGBORCD6JT4) := by
  have h193 : (TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4)) → (PreconnectedSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (spADGBORCD6JT4))
  have h189 : PreconnectedSpace (spADGBORCD6JT4) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spADGBORCD6JT4)) (TopologyByExample.StronglyConnectedSpace (spADGBORCD6JT4)) fact4HZLJRYIKPQM h193
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQG5JMANHLWGR : ¬(TopologicalSpace.MetrizableSpace (spADGBORCD6JT4)) := by
  have h195 : (CompactSpace (spADGBORCD6JT4)) → (TopologicalSpace.MetrizableSpace (spADGBORCD6JT4)) → (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) → (DiscreteTopology (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2 h3
    let : CompactSpace (spADGBORCD6JT4) := h1
    let : TopologicalSpace.MetrizableSpace (spADGBORCD6JT4) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (spADGBORCD6JT4))
  have h194 : ¬(TopologicalSpace.MetrizableSpace (spADGBORCD6JT4)) := propLogicIKPKEEQQCJIO (CompactSpace (spADGBORCD6JT4)) (DiscreteTopology (spADGBORCD6JT4)) (TopologicalSpace.MetrizableSpace (spADGBORCD6JT4)) (TopologyByExample.UniquelyHomogeneousSpace (spADGBORCD6JT4)) factBAI4O5LMW2FX factLL35DEHZTFTT factD4IJRGLCIYQC h195
  exact h194
private theorem factR6AALGKHZ5UC : ¬(TopologyByExample.RigidSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.alexandroff-duplicate-rigid» (X := (ℕ → Bool)))
private theorem factLVCLEAVY6GDI : ¬(TopologyByExample.RigidSpace (spRS2SI3FW32HM)) :=
  propLogicNACS6WE5I6RT _ _ _ factR6AALGKHZ5UC («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factM4Y4AWY37JCZ : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factJNZQUIQNP5H4 («conditional_rule.alexandroff-duplicate-finite-homeomorphism-group» (X := (ℕ → Bool)))
private theorem factSNZC72CVPINU : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRS2SI3FW32HM)) :=
  propLogicNACS6WE5I6RT _ _ _ factM4Y4AWY37JCZ («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factEZ2IDI5ZZW3G : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factQD4XOBC7PB3Y («conditional_rule.alexandroff-duplicate-countable-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact66JVWLD2K443 : ¬(TopologyByExample.CountableHomeomorphismGroup (spRS2SI3FW32HM)) :=
  propLogicNACS6WE5I6RT _ _ _ factEZ2IDI5ZZW3G («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factWTBD7CP42I7H : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factCUE3PJ65QAKL («conditional_rule.alexandroff-duplicate-abelian-homeomorphism-group» (X := (ℕ → Bool)))
private theorem factCSWV2ZXMTM2V : ¬(TopologyByExample.AbelianHomeomorphismGroup (spRS2SI3FW32HM)) :=
  propLogicNACS6WE5I6RT _ _ _ factWTBD7CP42I7H («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factRFJV3JSJTKRG : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factNB64YOUWEL55 («conditional_rule.alexandroff-duplicate-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem factVTQKBIOF34XQ : ¬(TopologyByExample.TorsionHomeomorphismGroup (spRS2SI3FW32HM)) :=
  propLogicNACS6WE5I6RT _ _ _ factRFJV3JSJTKRG («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factHNSPUJ6J32HY : ¬(TopologyByExample.CompactOpenHomeoGroup (spRS2SI3FW32HM)) :=
  propLogicJTINVRQPEKBV _ _ _ factZJ3KCVIMI5A5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factC64RAF3DNLIU : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
private theorem fact67M2YIJSVZ5N : LindelofSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factBT7MKTLRPNFQ (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
private theorem factKARI2OJD7JQ6 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ fact67M2YIJSVZ5N («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
private theorem fact3J6L3TXIJNFU : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
private theorem factGB5GQ6N5W554 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factM4TM5SNPEIIX : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factKARI2OJD7JQ6 factGB5GQ6N5W554 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factWQMFNO2LVQLI : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factC64RAF3DNLIU factM4TM5SNPEIIX (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKP4MDLPLBWKL : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h229 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h229
private theorem factMS64DLLI5SQF : ¬(TopologyByExample.HomogeneousSpace (spRS2SI3FW32HM)) :=
  have _h230 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h231 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicTFPEMK7M3Q2Y _ _ _ factWQMFNO2LVQLI Shared00.factQGMJTNJGMRI2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factYR3WFDUA2VJA : ¬(TopologyByExample.BihomogeneousSpace (spRS2SI3FW32HM)) :=
  propLogicHSOW4744KAQM _ _ factMS64DLLI5SQF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spRS2SI3FW32HM)))
private theorem factG6G2H7GEYPE2 : ¬(PreconnectedSpace (spRS2SI3FW32HM)) :=
  have _h237 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h238 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factV4S6ZVWCAWSC : ¬(TotallySeparatedSpace (spRS2SI3FW32HM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCGGJ3LE27BCM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factSKYCVGC4WNSJ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRS2SI3FW32HM)) :=
  propLogicYFONIEFLNX4A _ _ _ factG6G2H7GEYPE2 factV4S6ZVWCAWSC (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spRS2SI3FW32HM)) (h2 := h2))
private theorem factHLPXPCFROUO4 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.alexandroff-duplicate-discrete» (X := (ℕ → Bool)))
private theorem factJJZIUOJNVZTM : ¬(DiscreteTopology (spRS2SI3FW32HM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHLPXPCFROUO4 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factLC5GTCJCTOFT : ¬(TopologyByExample.UniquelyHomogeneousSpace (spRS2SI3FW32HM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factG6G2H7GEYPE2 factJJZIUOJNVZTM (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spRS2SI3FW32HM)) (h2 := h2))
private theorem factWMJVCSNCK3F6 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact3BELMNYEYRYN (fun _ ↦ «conditional_rule.alexandroff-duplicate-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem factS5OCM4KGF67R : TopologyByExample.FinitelyManyOrbitsSpace (spRS2SI3FW32HM) :=
  propLogicNA4FZDH3CX7X _ _ _ factWMJVCSNCK3F6 Shared00.factM4ZBDAXZEQQY (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factIOBCSS7EZQXU : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicT7T5LXDE5WUS _ _ _ Shared00.fact5GLI347YJ3VN Shared00.factM6MNJHGZ2VKI («conditional_rule.alexandroff-duplicate-open-orbits» (X := (ℕ → Bool)))
private theorem factP2BQKAG6QKQT : ¬(TopologyByExample.OpenOrbitsSpace (spRS2SI3FW32HM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factIOBCSS7EZQXU («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factCGS7U3WEJAK3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared00.factXMEK3QJDUOQB («conditional_rule.alexandroff-duplicate-homeomorphism-fixed-point-property» (X := (ℕ → Bool)))
private theorem factHWRYL4KG7352 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRS2SI3FW32HM)) :=
  propLogic6XSIBGJM5SVG _ _ _ factCGS7U3WEJAK3 Shared00.factKLRCSTY7PWCG («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factB72XALDKEVBX : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIOBCSS7EZQXU (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factH362U56S52HE : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRS2SI3FW32HM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factB72XALDKEVBX («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factCXZM6464L3HT : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factSO5UJFBROD46 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicCMPIRBUYC3IY _ _ factCXZM6464L3HT (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h1 := h1))
private theorem factIU5MDGUNYP5S : TopologyByExample.CountableDenseHomogeneousSpace (spRS2SI3FW32HM) :=
  propLogicNA4FZDH3CX7X _ _ _ factSO5UJFBROD46 Shared00.factCQWQVR4B5RDS (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem fact45L5DCD2ASCK : ¬(CompletelyRegularSpace (spRS2SI3FW32HM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGJXCDHAL7ER6 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factCEMLJGMUD34S : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRS2SI3FW32HM)) :=
  propLogicHSOW4744KAQM _ _ fact45L5DCD2ASCK (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spRS2SI3FW32HM)))
private theorem factU2Q6OHMULTOL : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared00.fact5GLI347YJ3VN («conditional_rule.alexandroff-duplicate-t1» (X := (ℕ → Bool)))
private theorem factBJ32GF4DOFWD : T1Space (spRS2SI3FW32HM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factU2Q6OHMULTOL Shared00.factSLNXFEIEW5TO («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factE4STO4FRRIPV : ¬(T2Space (spRS2SI3FW32HM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5UOXRVU5EYUJ («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factJXID4HNZ3F5L : ¬(CompactSpace (spRS2SI3FW32HM)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3OMUMSVLVNQ6 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factQSNBNAICVQZC : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factKARI2OJD7JQ6 factCXZM6464L3HT (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factAIW3CP7QH2PE : ¬(TopologicalSpace.MetrizableSpace (spRS2SI3FW32HM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factUWVUJGGAAPKC : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
private theorem factGMDDHDN6TXES : ¬(Finite (spRS2SI3FW32HM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUWVUJGGAAPKC («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factFLS4SVQPWRRB : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared00.factXKCA2SNCBRKI («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → Bool)))
private theorem factLX7UQ7BW6AQ4 : T0Space (spRS2SI3FW32HM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFLS4SVQPWRRB Shared00.factIW6MV2RDQ7H2 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (spRNLFKX4C22JW)))
private theorem factX6DJSFZDLQ22 : ¬(TopologyByExample.RigidSpace (spPT3UXWYZGI3N)) :=
  propLogicNACS6WE5I6RT _ _ _ factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factIU56WELID2KJ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spPT3UXWYZGI3N)) :=
  propLogicNACS6WE5I6RT _ _ _ fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factJUVTWCGJDMGK : ¬(TopologyByExample.CountableHomeomorphismGroup (spPT3UXWYZGI3N)) :=
  propLogicNACS6WE5I6RT _ _ _ factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factS2CDJBSMRKXC : ¬(TopologyByExample.AbelianHomeomorphismGroup (spPT3UXWYZGI3N)) :=
  propLogicNACS6WE5I6RT _ _ _ fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factOHALQGJBGAJA : ¬(TopologyByExample.TorsionHomeomorphismGroup (spPT3UXWYZGI3N)) :=
  propLogicNACS6WE5I6RT _ _ _ factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factEHWMIKPMBQIR : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
private theorem factOZFMTKGZF4FC : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
private theorem factKVG7BRSLOABO : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
private theorem factFDET4TVBGB67 : RegularSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
private theorem factSM6BC5PL2N4H : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem factTWJR3MNZT5G2 : FrechetUrysohnSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factSM6BC5PL2N4H (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MetricFan)))
private theorem fact67LASIFB6W6A : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
private theorem factFFLQEO6ITOXF : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MetricFan) :=
  propLogicOZGEHFF4T52M _ _ _ _ _ factOZFMTKGZF4FC factFDET4TVBGB67 factTWJR3MNZT5G2 fact67LASIFB6W6A (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem factKUEDG4L4XG43 : ¬(TopologyByExample.CompactOpenHomeoGroup (spPT3UXWYZGI3N)) :=
  propLogicJTINVRQPEKBV _ _ _ factFFLQEO6ITOXF («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factRNFY5DU2ME4R : T2Space TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
private theorem factXHQWLYAEVSPG : T1Space TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factRNFY5DU2ME4R (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
private theorem factNOND76Q2SXA5 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogicVXPYTCAQVOBL _ _ _ factOZFMTKGZF4FC factXHQWLYAEVSPG (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVOUPCFAS55WX : Nontrivial (CofiniteTopology ℕ) := by
  have h325 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h325
  have h324 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h325
    exact (inferInstance))
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLTEHJQAX7S7X : Nonempty TopologyByExample.MetricFan := by
  have h327 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h327
private theorem factBXML6JDC2FWF : ¬(TopologyByExample.HomogeneousSpace (spPT3UXWYZGI3N)) :=
  have _h326 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h328 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factX5L76W6PFZST factNOND76Q2SXA5 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factKDSB6374YO7G : ¬(TopologyByExample.BihomogeneousSpace (spPT3UXWYZGI3N)) :=
  propLogicHSOW4744KAQM _ _ factBXML6JDC2FWF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPT3UXWYZGI3N)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h335 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h335
  have h334 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h335
    exact (inferInstance))
  exact h334
private theorem factETFUW7PZECO2 : ¬(PreconnectedSpace (spPT3UXWYZGI3N)) :=
  have _h336 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h337 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factJXU4XCFLNL7F : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem factEVIL6MHBE5QO : ¬(TotallySeparatedSpace (spPT3UXWYZGI3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJXU4XCFLNL7F («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factTMMG33QK4NCE : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spPT3UXWYZGI3N)) :=
  propLogicYFONIEFLNX4A _ _ _ factETFUW7PZECO2 factEVIL6MHBE5QO (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spPT3UXWYZGI3N)) (h2 := h2))
private theorem factF6IJFFK4YWJN : ¬(DiscreteTopology (spPT3UXWYZGI3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factWXZHYZKLU6DL : ¬(TopologyByExample.UniquelyHomogeneousSpace (spPT3UXWYZGI3N)) :=
  propLogicLWJE4IVQAAPA _ _ _ factETFUW7PZECO2 factF6IJFFK4YWJN (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spPT3UXWYZGI3N)) (h2 := h2))
private theorem factWNXD2UICLSSE : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.MetricFan)))
private theorem factMGLQU2BMKQVH : TopologyByExample.FinitelyManyOrbitsSpace (spPT3UXWYZGI3N) :=
  propLogicNA4FZDH3CX7X _ _ _ factJX7NETZE45DT factWNXD2UICLSSE (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factBW35J7NAAIOS : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic5WFBFOOQH3TN _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem factAILSYX22765J : ¬(TopologyByExample.OpenOrbitsSpace (spPT3UXWYZGI3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ factBW35J7NAAIOS («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5EUN3I2HMM3S : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.MetricFan)))
private theorem fact3QO5H3TAMLLU : TopologyByExample.HomeomorphismFixedPointProperty (spPT3UXWYZGI3N) :=
  have _h359 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h360 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicV6SBFFCWOE6F _ _ _ _ factX5L76W6PFZST factNOND76Q2SXA5 fact5EUN3I2HMM3S («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factRK4MMP5MR6QY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MetricFan) :=
  propLogicBTI3WTX5LYSO _ _ factBW35J7NAAIOS (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem factF5HZUTKIVSMS : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spPT3UXWYZGI3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ factRK4MMP5MR6QY («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4P6RP6FBJUFD : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h368 : Countable ℕ := inferInstance
  let : Countable ℕ := h368
  (by
    let X := ℕ
    let h_countable := h368
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
private theorem fact25QZXQXUS6KN : Countable TopologyByExample.MetricFan := inferInstance
private theorem factA3NIYJQFF5WV : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogicVXPYTCAQVOBL _ _ _ fact25QZXQXUS6KN factSM6BC5PL2N4H (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact7WSWFO65MDNI : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ fact67LASIFB6W6A (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem factO6IBJE5XPTP3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPT3UXWYZGI3N)) :=
  propLogicHI6W2S3HT4NO _ _ _ _ _ _ _ fact4P6RP6FBJUFD factA3NIYJQFF5WV factOZFMTKGZF4FC fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factHECXAZXRAQUE : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h379 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h379
  (by
    let X := ℕ
    let h_infinite := h379
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
private theorem factJSWYPT4YJMWV : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h380 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogic6MCVFZMEVICZ _ _ _ _ _ _ factVBONXKV6KFI6 fact4P6RP6FBJUFD fact3VXDTSFHJJO3 factHECXAZXRAQUE factJCEBDQ4ON5VU (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
private theorem factCO4ZXCV44Z3K : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogicNXLAYIACK4BU _ _ _ factS75TC3KILXIM factJSWYPT4YJMWV (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem factEF46D6G637FI : ¬(CompletelyRegularSpace (spPT3UXWYZGI3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factKBFJM5LC2AGS : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPT3UXWYZGI3N)) :=
  propLogicHSOW4744KAQM _ _ factEF46D6G637FI (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spPT3UXWYZGI3N)))
private theorem factZE4ZV7GGO3YI : T1Space (spPT3UXWYZGI3N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3VXDTSFHJJO3 factXHQWLYAEVSPG («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factJV72D4JMHO6H : ¬(T2Space (spPT3UXWYZGI3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factDAFX44QMVXGW : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ fact67LASIFB6W6A (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem factWJXFNPOQKOWY : ¬(CompactSpace (spPT3UXWYZGI3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factX2BEMCJCDCHO : ¬(TopologicalSpace.MetrizableSpace (spPT3UXWYZGI3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factXSECVWFXTUKP : ¬(Finite (spPT3UXWYZGI3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factAMGLAMQJFVLI : T0Space TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factOZFMTKGZF4FC (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem factSYGXUAHRRNWQ : T0Space (spPT3UXWYZGI3N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPB6WJRHL67RS factAMGLAMQJFVLI («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factXAXTEVVAROJZ : ¬(TopologyByExample.RigidSpace (spS3B6USR7H22Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factIXZTQJ62KNZ6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spS3B6USR7H22Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factJ4ENNMWRIZNB («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factW4K6IVEOZ6AO : ¬(TopologyByExample.CountableHomeomorphismGroup (spS3B6USR7H22Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT3ZWB44OM2BL («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factUQKPV6ONKVMG : ¬(TopologyByExample.AbelianHomeomorphismGroup (spS3B6USR7H22Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFNFY4O7QCT7F («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact5DYVA4TGA6UU : ¬(TopologyByExample.TorsionHomeomorphismGroup (spS3B6USR7H22Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factJFCQLTX7VCLQ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factAYK33XCG7E4A : ¬(TopologyByExample.CompactOpenHomeoGroup (spS3B6USR7H22Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factP674HZ4WDDYT («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h414 : Nonempty (ℕ → ℕ) := inferInstance
  exact h414
private theorem fact7QW4EOU4TINA : ¬(TopologyByExample.HomogeneousSpace (spS3B6USR7H22Q)) :=
  have _h415 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h416 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factV7XBV4C2KWCK factX5L76W6PFZST («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factQBNGZB46Z6RK : ¬(TopologyByExample.BihomogeneousSpace (spS3B6USR7H22Q)) :=
  propLogicHSOW4744KAQM _ _ fact7QW4EOU4TINA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spS3B6USR7H22Q)))
private theorem factRC4T26ZN24YJ : ¬(PreconnectedSpace (spS3B6USR7H22Q)) :=
  have _h422 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h423 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factVALZFBNBRBSQ : ¬(TotallySeparatedSpace (spS3B6USR7H22Q)) :=
  propLogicEORSNBC7IGRK _ _ _ factJXU4XCFLNL7F («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factDTFBEFN3LA4B : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spS3B6USR7H22Q)) :=
  propLogicYFONIEFLNX4A _ _ _ factRC4T26ZN24YJ factVALZFBNBRBSQ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spS3B6USR7H22Q)) (h2 := h2))
private theorem fact4RUTIYZHRYFR : ¬(DiscreteTopology (spS3B6USR7H22Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factCWOTVOZHYBGS : ¬(TopologyByExample.UniquelyHomogeneousSpace (spS3B6USR7H22Q)) :=
  propLogicLWJE4IVQAAPA _ _ _ factRC4T26ZN24YJ fact4RUTIYZHRYFR (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spS3B6USR7H22Q)) (h2 := h2))
private theorem factQXYO3BNUM4KD : TopologyByExample.FinitelyManyOrbitsSpace (spS3B6USR7H22Q) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVHE5QULBVP2H factJX7NETZE45DT (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact44EP6VWCZSX5 : TopologyByExample.OpenOrbitsSpace (spS3B6USR7H22Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6QRCJBQEHPBU factSEJJBNTGHRKK («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factLZGC7VZJJ3WD : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spS3B6USR7H22Q)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factU3N3TVTXNVRE factRM37QVHJLTIX («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factNRISCKHRYAK7 : TopologyByExample.StronglyLocallyHomogeneousSpace (spS3B6USR7H22Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTTH5JFA3FRHK factBW5AC2VPIGY2 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factNBFSQ3B3SPLH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spS3B6USR7H22Q)) :=
  propLogicKNQCX7CQS3S3 _ _ _ _ _ _ _ Shared00.factKH3PD26I725J fact4P6RP6FBJUFD factS75TC3KILXIM factX5TZ4XDJTGTY («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact5RZ35YQLLJJ3 : ¬(CompletelyRegularSpace (spS3B6USR7H22Q)) :=
  propLogicEORSNBC7IGRK _ _ _ factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factR33VGVUYS7EI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spS3B6USR7H22Q)) :=
  propLogicHSOW4744KAQM _ _ fact5RZ35YQLLJJ3 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spS3B6USR7H22Q)))
private theorem fact4SNWH53UQAVU : T1Space (spS3B6USR7H22Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2BL7I3WPHVZ6 fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factE7ZVQTPBWHYX : ¬(T2Space (spS3B6USR7H22Q)) :=
  propLogicEORSNBC7IGRK _ _ _ factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factVETNTYUC5WDV : ¬(CompactSpace (spS3B6USR7H22Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factDY6AI3HFQEFS : ¬(TopologicalSpace.MetrizableSpace (spS3B6USR7H22Q)) :=
  propLogicEORSNBC7IGRK _ _ _ factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact5TZBLJH2SF66 : ¬(Finite (spS3B6USR7H22Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDOUOCIB5PEX5 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factMFZNN2IBQURP : T0Space (spS3B6USR7H22Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFEKHBV24A2NF factPB6WJRHL67RS («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem factN3F3YWU5XR2P : ¬(TopologyByExample.RigidSpace (spYK3AMBLFGF3I)) :=
  propLogicNACS6WE5I6RT _ _ _ factQ4EWCHLCQ4ID («conditional_rule.sum-not-rigid-clauses» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factNY5L6NH6OTKU : ¬(TopologyByExample.FiniteHomeomorphismGroup (spYK3AMBLFGF3I)) :=
  propLogicNACS6WE5I6RT _ _ _ factFSTRYZSOKFV3 («conditional_rule.sum-finite-homeo-reflects» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factDWIC6PD4SMBW : ¬(TopologyByExample.CountableHomeomorphismGroup (spYK3AMBLFGF3I)) :=
  propLogicNACS6WE5I6RT _ _ _ factCV6FEQQFH7XX («conditional_rule.sum-countable-homeo-reflects» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factWM3TFZTEP3T2 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spYK3AMBLFGF3I)) :=
  propLogicNACS6WE5I6RT _ _ _ fact7M6WHVJJ2HWS («conditional_rule.sum-abelian-homeo-reflects» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factLCZNVRY7VY5S : ¬(TopologyByExample.TorsionHomeomorphismGroup (spYK3AMBLFGF3I)) :=
  propLogicNACS6WE5I6RT _ _ _ factC2BPIIS45OVR («conditional_rule.sum-torsion-homeo-reflects» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factDASIV7IMC5W3 : ¬(TopologyByExample.CompactOpenHomeoGroup (spYK3AMBLFGF3I)) :=
  propLogicNACS6WE5I6RT _ _ _ factZJ3KCVIMI5A5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem fact7N2W3MBFK7OR : ¬(TotallyDisconnectedSpace (spRNLFKX4C22JW)) :=
  propLogic35ABAMOZBBM3 _ _ _ factPN7ZMUWOE37F factJYDSO5MIHKXQ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (spRNLFKX4C22JW)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h474 : Nonempty Unit := inferInstance
  exact h474
private theorem factEVMBDCXI325I : ¬(TopologyByExample.HomogeneousSpace (spYK3AMBLFGF3I)) :=
  have _h473 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  have _h475 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicYKPW44Q5KJOU _ _ _ _ _ fact7N2W3MBFK7OR Shared00.fact6RO6MRN2JPXT («conditional_rule.sum-mismatch-not-homogeneous» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factOAPFDLHGZF25 : ¬(TopologyByExample.BihomogeneousSpace (spYK3AMBLFGF3I)) :=
  propLogicHSOW4744KAQM _ _ factEVMBDCXI325I (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spYK3AMBLFGF3I)))
private theorem factAWDYNBI4BFXR : ¬(PreconnectedSpace (spYK3AMBLFGF3I)) :=
  have _h481 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  have _h482 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factRPZMMIPTSPXL : ¬(TotallySeparatedSpace (spYK3AMBLFGF3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factCGGJ3LE27BCM («conditional_rule.sum-totally-separated» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factODPEHYHSXXBB : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spYK3AMBLFGF3I)) :=
  propLogicYFONIEFLNX4A _ _ _ factAWDYNBI4BFXR factRPZMMIPTSPXL (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spYK3AMBLFGF3I)) (h2 := h2))
private theorem factPVSJZMTHB4BW : ¬(DiscreteTopology (spYK3AMBLFGF3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJYDSO5MIHKXQ («conditional_rule.sum-discrete» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factQGAFJOVAIJL3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spYK3AMBLFGF3I)) :=
  propLogicLWJE4IVQAAPA _ _ _ factAWDYNBI4BFXR factPVSJZMTHB4BW (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spYK3AMBLFGF3I)) (h2 := h2))
private theorem factJ5GF73NQP6EL : TopologyByExample.FinitelyManyOrbitsSpace (spYK3AMBLFGF3I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factM4ZBDAXZEQQY Shared00.factOLGLR5ZMB4EB (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factRAVJU5MMCEOR : TopologyByExample.OpenOrbitsSpace (spYK3AMBLFGF3I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5L7VLO3FQXPZ Shared00.factIQA5ETZ4WE6D («conditional_rule.sum-open-orbits» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factCPP4UYIJOTWE : ¬(TopologyByExample.HasIsolatedPoint (spRNLFKX4C22JW)) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factBKK3LXXM6TMN Shared00.factBQHIZV2HQA2B (fun _ _ ↦ «conditional_rule.hyperconnected-isolated-point-implies-separable» (X := (spRNLFKX4C22JW)))
private theorem factCC7X5RMVJIR3 : TopologyByExample.HomeomorphismFixedPointProperty (spYK3AMBLFGF3I) :=
  have _h498 : Nonempty (spRNLFKX4C22JW) := condition34TI6M2XTMHS
  have _h499 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN factCPP4UYIJOTWE («conditional_rule.sum-nd-hfpp-right» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factKQLAGWJ4OD7S : TopologyByExample.StronglyLocallyHomogeneousSpace (spYK3AMBLFGF3I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW7LCEOYD2LWT Shared00.factJ6SKHGAGWVHS («conditional_rule.sum-strongly-locally-homogeneous» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factTEDFZDQESDR6 : TopologyByExample.CountableDenseHomogeneousSpace (spYK3AMBLFGF3I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factCQWQVR4B5RDS Shared00.factMX2RCWVFLGQL (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factJDI7GCAB7WCL : ¬(CompletelyRegularSpace (spYK3AMBLFGF3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGJXCDHAL7ER6 («conditional_rule.sum-completely-regular» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factNXDVTK7HZH2H : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYK3AMBLFGF3I)) :=
  propLogicHSOW4744KAQM _ _ factJDI7GCAB7WCL (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spYK3AMBLFGF3I)))
private theorem factY4VZ3XQUOESO : T1Space (spYK3AMBLFGF3I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSLNXFEIEW5TO Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factIA4DD4NDT6AP : ¬(T2Space (spYK3AMBLFGF3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5UOXRVU5EYUJ («conditional_rule.sum-t2» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factX2SBLQYPCSTX : ¬(CompactSpace (spYK3AMBLFGF3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3OMUMSVLVNQ6 («conditional_rule.sum-compact» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factY6QZKTJXLOZK : ¬(TopologicalSpace.MetrizableSpace (spYK3AMBLFGF3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRLBLHAQRHPYU («conditional_rule.sum-metrizable» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factQTJADFYQJVMW : ¬(Finite (spYK3AMBLFGF3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factA2EJOJKMBCYB («conditional_rule.sum-finite» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factQRJALTYE2B4L : T0Space (spYK3AMBLFGF3I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIW6MV2RDQ7H2 Shared00.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (spRNLFKX4C22JW)) (Y := (Unit)))
private theorem factG7URXPWOPXYB : ¬(TopologyByExample.RigidSpace (spTPKERFJLM7MT)) :=
  propLogicJTINVRQPEKBV _ _ _ factR6AALGKHZ5UC («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact5KTZYF45ILYK : ¬(TopologyByExample.FiniteHomeomorphismGroup (spTPKERFJLM7MT)) :=
  propLogicJTINVRQPEKBV _ _ _ factM4Y4AWY37JCZ («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factUHSWQCRI6EBE : ¬(TopologyByExample.CountableHomeomorphismGroup (spTPKERFJLM7MT)) :=
  propLogicJTINVRQPEKBV _ _ _ factEZ2IDI5ZZW3G («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factR44FJC47SBD4 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spTPKERFJLM7MT)) :=
  propLogicJTINVRQPEKBV _ _ _ factWTBD7CP42I7H («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factFEFO6RPAOVNC : ¬(TopologyByExample.TorsionHomeomorphismGroup (spTPKERFJLM7MT)) :=
  propLogicJTINVRQPEKBV _ _ _ factRFJV3JSJTKRG («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factHLFWBCIC7ETO : TotallySeparatedSpace Bool :=
  propLogic5YCGARLOECJA _ _ _ Shared00.factDWDE2TH7222K Shared00.factL2AEPAGEGLDJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
private theorem factXVIM4DI57N57 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factHLFWBCIC7ETO («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem factP7PXUE5S4IXZ : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factXVIM4DI57N57 («conditional_rule.alexandroff-duplicate-totally-separated» (X := (ℕ → Bool)))
private theorem fact7PW7ETNMQEEZ : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factP7PXUE5S4IXZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact6EQQNG2OQ3DL : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared00.factD66FVHDWD7OV («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
private theorem factMTUEYHXTSV3W : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared00.factE6LKLEVN3DST («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
private theorem fact2POME4IA2N3K : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact6EQQNG2OQ3DL factMTUEYHXTSV3W (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact4N44THHPW6IE : TopologyByExample.CompactOpenHomeoGroup (spTPKERFJLM7MT) :=
  have _h546 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h547 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ factX5L76W6PFZST fact7PW7ETNMQEEZ factRVO4HR4FUZVT fact2POME4IA2N3K («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factZ6MSB2PZBM4I : ¬(TopologyByExample.HomogeneousSpace (spTPKERFJLM7MT)) :=
  have _h550 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h551 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factX5L76W6PFZST fact7PW7ETNMQEEZ («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factHXPE57GAQMME : ¬(TopologyByExample.BihomogeneousSpace (spTPKERFJLM7MT)) :=
  propLogicHSOW4744KAQM _ _ factZ6MSB2PZBM4I (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTPKERFJLM7MT)))
private theorem fact3KILMMEYA5UT : ¬(PreconnectedSpace (spTPKERFJLM7MT)) :=
  have _h557 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h558 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factCK5KB2RSQZE5 : ¬(TotallySeparatedSpace (spTPKERFJLM7MT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJXU4XCFLNL7F («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factHBOL7MTBMNEL : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spTPKERFJLM7MT)) :=
  propLogicYFONIEFLNX4A _ _ _ fact3KILMMEYA5UT factCK5KB2RSQZE5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spTPKERFJLM7MT)) (h2 := h2))
private theorem factY7MMRITLYJSB : ¬(DiscreteTopology (spTPKERFJLM7MT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factHLPXPCFROUO4 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factWD7JDERWNVIB : ¬(TopologyByExample.UniquelyHomogeneousSpace (spTPKERFJLM7MT)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact3KILMMEYA5UT factY7MMRITLYJSB (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spTPKERFJLM7MT)) (h2 := h2))
private theorem factHAXIU44PR2GG : TopologyByExample.FinitelyManyOrbitsSpace (spTPKERFJLM7MT) :=
  propLogicNA4FZDH3CX7X _ _ _ factJX7NETZE45DT factWMJVCSNCK3F6 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factOV274SPKTIDT : ¬(TopologyByExample.OpenOrbitsSpace (spTPKERFJLM7MT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factIOBCSS7EZQXU («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact6IGMLVTDTSV2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spTPKERFJLM7MT)) :=
  propLogic6XSIBGJM5SVG _ _ _ factRM37QVHJLTIX factCGS7U3WEJAK3 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factPRMEJYXWPAKD : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spTPKERFJLM7MT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factB72XALDKEVBX («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factT4EBMDAQBC36 : ¬(TopologicalSpace.SeparableSpace (spTPKERFJLM7MT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factCXZM6464L3HT («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factOFLE7U2LZFUJ : TopologyByExample.CountableDenseHomogeneousSpace (spTPKERFJLM7MT) :=
  propLogicCMPIRBUYC3IY _ _ factT4EBMDAQBC36 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spTPKERFJLM7MT)) (h1 := h1))
private theorem factCIOLCTSKZHJP : ¬(CompletelyRegularSpace (spTPKERFJLM7MT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factPIHSW2272GOV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTPKERFJLM7MT)) :=
  propLogicHSOW4744KAQM _ _ factCIOLCTSKZHJP (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spTPKERFJLM7MT)))
private theorem factAIO47TIX6YJR : T1Space (spTPKERFJLM7MT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3VXDTSFHJJO3 factU2Q6OHMULTOL («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factCH2RUWVNGAYS : ¬(T2Space (spTPKERFJLM7MT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factVUV3D4HXRJW2 : CompactSpace (spTPKERFJLM7MT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVBONXKV6KFI6 fact6EQQNG2OQ3DL («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factBBLUEFY6ADSE : ¬(TopologicalSpace.MetrizableSpace (spTPKERFJLM7MT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factBYUL2YL2QXWB : ¬(Finite (spTPKERFJLM7MT)) :=
  propLogicFV2LFWBCLOWO _ _ _ factUWVUJGGAAPKC («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factXXFLF335EAKK : T0Space (spTPKERFJLM7MT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPB6WJRHL67RS factFLS4SVQPWRRB («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factOCZXYZ7IKROK : ¬(TopologyByExample.RigidSpace (spL6JUDHWQTIFD)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factHOOC6ICAGLFC («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factJFLTJIXDJUGN : ¬(TopologyByExample.FiniteHomeomorphismGroup (spL6JUDHWQTIFD)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMHW7LCPZ676V («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factUYND7ZHS3Z4F : ¬(TopologyByExample.CountableHomeomorphismGroup (spL6JUDHWQTIFD)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factCEFDYPNAXD5I («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factGRFWQGWIRQUT : ¬(TopologyByExample.AbelianHomeomorphismGroup (spL6JUDHWQTIFD)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factG6VX4MAGOAPC («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factH76ZMKQT7Z7G : ¬(TopologyByExample.TorsionHomeomorphismGroup (spL6JUDHWQTIFD)) :=
  propLogicNACS6WE5I6RT _ _ _ factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factKLYGYX3YQAH4 : TotallySeparatedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogicILAKSUV5ZV37 _ _ _ Shared00.factMEAHXZOEB3PN Shared00.fact63YPOAU5RNYS (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factC77MQB5ELENE : TotallyDisconnectedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factKLYGYX3YQAH4 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUDPJ2WKFMHK2 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h611 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h611
private theorem fact7HMIDWR7KTQK : TopologyByExample.CompactOpenHomeoGroup (spL6JUDHWQTIFD) :=
  have _h610 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h612 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ factX5L76W6PFZST factC77MQB5ELENE factRVO4HR4FUZVT Shared00.factPGAKJHNDGK5A («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factZ5DKW3ZDKGEH : ¬(TopologyByExample.HomogeneousSpace (spL6JUDHWQTIFD)) :=
  have _h615 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h616 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factX5L76W6PFZST factC77MQB5ELENE («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factH275322OE3TX : ¬(TopologyByExample.BihomogeneousSpace (spL6JUDHWQTIFD)) :=
  propLogicHSOW4744KAQM _ _ factZ5DKW3ZDKGEH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spL6JUDHWQTIFD)))
private theorem fact26HAD7BE4KVI : ¬(PreconnectedSpace (spL6JUDHWQTIFD)) :=
  have _h622 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h623 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factVI6BW4WA6U3J : ¬(TotallySeparatedSpace (spL6JUDHWQTIFD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJXU4XCFLNL7F («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factQI7J5VGLRHZT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spL6JUDHWQTIFD)) :=
  propLogicYFONIEFLNX4A _ _ _ fact26HAD7BE4KVI factVI6BW4WA6U3J (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spL6JUDHWQTIFD)) (h2 := h2))
private theorem factQJW6VUWSJRRU : ¬(DiscreteTopology (spL6JUDHWQTIFD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factX7PIX676BYQG («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factAASNGFTQVGAC : ¬(TopologyByExample.UniquelyHomogeneousSpace (spL6JUDHWQTIFD)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact26HAD7BE4KVI factQJW6VUWSJRRU (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spL6JUDHWQTIFD)) (h2 := h2))
private theorem factBNGTZJFWFM2P : TopologyByExample.FinitelyManyOrbitsSpace (spL6JUDHWQTIFD) :=
  propLogicNA4FZDH3CX7X _ _ _ factJX7NETZE45DT Shared00.fact34K6R5JDGI2U (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factTE5RLXR5G652 : TopologyByExample.OpenOrbitsSpace (spL6JUDHWQTIFD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSEJJBNTGHRKK Shared00.fact7G4LY6F377PI («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factQOY7RTKQUZ4G : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spL6JUDHWQTIFD)) :=
  propLogic6XSIBGJM5SVG _ _ _ factRM37QVHJLTIX Shared00.factYU3AAZ2E7IHE («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factPGOZHBZKJWHU : TopologyByExample.StronglyLocallyHomogeneousSpace (spL6JUDHWQTIFD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBW5AC2VPIGY2 Shared00.factIW7P4XLNJLGF («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact6BUQ2ELCHCBI : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
private theorem factTVKFWGSDSVDR : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spL6JUDHWQTIFD)) :=
  have _h642 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h643 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ fact6BUQ2ELCHCBI Shared00.factJ665OG7JBF63 factX5L76W6PFZST factC77MQB5ELENE factJCEBDQ4ON5VU («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact7JDBV3EV2X23 : ¬(CompletelyRegularSpace (spL6JUDHWQTIFD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact2DXGJPAQDHU3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spL6JUDHWQTIFD)) :=
  propLogicHSOW4744KAQM _ _ fact7JDBV3EV2X23 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spL6JUDHWQTIFD)))
private theorem factLICI4GHKFD7J : T1Space (spL6JUDHWQTIFD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3VXDTSFHJJO3 Shared00.factWZ3LHVPPEI7E («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factKJZTM7WEG2IC : ¬(T2Space (spL6JUDHWQTIFD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact3QTT2VAYRPHP : CompactSpace (spL6JUDHWQTIFD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVBONXKV6KFI6 Shared00.factUPZMMXAU2WGX («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factFI6QMINDEYUK : ¬(TopologicalSpace.MetrizableSpace (spL6JUDHWQTIFD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact75JGGIZD5RSJ («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factISFCPYHPLNCW : ¬(Finite (spL6JUDHWQTIFD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBQPRXUJEFK7W («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factOVJVHRCJ2DR4 : T0Space (spL6JUDHWQTIFD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPB6WJRHL67RS Shared00.fact63YPOAU5RNYS («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426ZQYD3PABJ : ¬(TopologyByExample.RigidSpace (spIJSQOU3SPTHN)) := by
  have h662 : ((TopologyByExample.RigidSpace (spIJSQOU3SPTHN)) ↔ (TopologyByExample.RigidSpace (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spIJSQOU3SPTHN)) ↔ (TopologyByExample.RigidSpace (spADGBORCD6JT4)))
  have h661 : ¬(TopologyByExample.RigidSpace (spIJSQOU3SPTHN)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spIJSQOU3SPTHN)) (TopologyByExample.RigidSpace (spADGBORCD6JT4)) factBWGVHRON5B7C h662
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMUWEFW2BNYQY : ¬(TopologyByExample.FiniteHomeomorphismGroup (spIJSQOU3SPTHN)) := by
  have h664 : ((TopologyByExample.FiniteHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)))
  have h663 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spIJSQOU3SPTHN)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spIJSQOU3SPTHN)) (TopologyByExample.FiniteHomeomorphismGroup (spADGBORCD6JT4)) factX7TEKYH4K2AQ h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3YLSZ55Z6A7G : TopologyByExample.CountableHomeomorphismGroup (spIJSQOU3SPTHN) := by
  have h666 : ((TopologyByExample.CountableHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4)))
  have h665 : TopologyByExample.CountableHomeomorphismGroup (spIJSQOU3SPTHN) := propLogicKYWSBY647C7G (TopologyByExample.CountableHomeomorphismGroup (spIJSQOU3SPTHN)) (TopologyByExample.CountableHomeomorphismGroup (spADGBORCD6JT4)) factZ3MUY5C7AO6W h666
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7IMOFWBL3VQP : TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN) := by
  have h668 : ((TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)))
  have h667 : TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN) := propLogicKYWSBY647C7G (TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN)) (TopologyByExample.AbelianHomeomorphismGroup (spADGBORCD6JT4)) factRSB5F4PKFEQR h668
  exact h667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRTTOJEDLHHAY : ¬(TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN)) := by
  have h670 : ((TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4)))
  have h669 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN)) := propLogic65OWCPMFE6TS (TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN)) (TopologyByExample.TorsionHomeomorphismGroup (spADGBORCD6JT4)) factK3IOY2SET3PY h670
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factANDYFR4XB7PU : TopologyByExample.CompactOpenHomeoGroup (spIJSQOU3SPTHN) := by
  have h672 : ((TopologyByExample.CompactOpenHomeoGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spIJSQOU3SPTHN)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spADGBORCD6JT4)))
  have h671 : TopologyByExample.CompactOpenHomeoGroup (spIJSQOU3SPTHN) := propLogicKYWSBY647C7G (TopologyByExample.CompactOpenHomeoGroup (spIJSQOU3SPTHN)) (TopologyByExample.CompactOpenHomeoGroup (spADGBORCD6JT4)) factBFAJSVD6RVZV h672
  exact h671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYAIPH4J2CTWV : Countable (spIJSQOU3SPTHN) := by
  have h676 : ((Countable (spIJSQOU3SPTHN)) ↔ (Countable (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (spIJSQOU3SPTHN)) ↔ (Countable (spADGBORCD6JT4)))
  have h675 : Countable (spIJSQOU3SPTHN) := propLogicKYWSBY647C7G (Countable (spIJSQOU3SPTHN)) (Countable (spADGBORCD6JT4)) factIHIV632Q5MZX h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKHSDIJINOMQZ : BaireSpace (spIJSQOU3SPTHN) := by
  have h678 : (((BaireSpace (spIJSQOU3SPTHN)))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (spIJSQOU3SPTHN))))
  have h677 : BaireSpace (spIJSQOU3SPTHN) := propLogicQ2XXCAEDUIB6 (BaireSpace (spIJSQOU3SPTHN)) h678
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ3ORPI5QGGJ7 : ¬(AlexandrovDiscrete (spADGBORCD6JT4)) := by
  have h681 : (AlexandrovDiscrete (spADGBORCD6JT4)) → (T1Space (spADGBORCD6JT4)) → (DiscreteTopology (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : AlexandrovDiscrete (spADGBORCD6JT4) := h1
    let : T1Space (spADGBORCD6JT4) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (spADGBORCD6JT4))
  have h680 : ¬(AlexandrovDiscrete (spADGBORCD6JT4)) := propLogicT6Q6UI2ZKA6R (AlexandrovDiscrete (spADGBORCD6JT4)) (DiscreteTopology (spADGBORCD6JT4)) (T1Space (spADGBORCD6JT4)) factQISSNWEHKZKI factD4IJRGLCIYQC h681
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGX33I2CXLLIG : ¬(AlexandrovDiscrete (spIJSQOU3SPTHN)) := by
  have h682 : (((AlexandrovDiscrete (spIJSQOU3SPTHN)) → (AlexandrovDiscrete (spADGBORCD6JT4)))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (spIJSQOU3SPTHN)) → (AlexandrovDiscrete (spADGBORCD6JT4))))
  have h679 : ¬(AlexandrovDiscrete (spIJSQOU3SPTHN)) := propLogicFMFBO3QBI4TO (AlexandrovDiscrete (spIJSQOU3SPTHN)) (AlexandrovDiscrete (spADGBORCD6JT4)) factJ3ORPI5QGGJ7 h682
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP32CGDEHEFA3 : ¬(TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) := by
  have h683 : (Countable (spIJSQOU3SPTHN)) → (BaireSpace (spIJSQOU3SPTHN)) → (TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) → (AlexandrovDiscrete (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1 h2 h3
    let : Countable (spIJSQOU3SPTHN) := h1
    let : BaireSpace (spIJSQOU3SPTHN) := h2
    let : TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (spIJSQOU3SPTHN))
  have h674 : ¬(TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) := propLogicIJYWD4CHIYP5 (AlexandrovDiscrete (spIJSQOU3SPTHN)) (BaireSpace (spIJSQOU3SPTHN)) (Countable (spIJSQOU3SPTHN)) (TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) factYAIPH4J2CTWV factKHSDIJINOMQZ factGX33I2CXLLIG h683
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFJE64A3KFTNM : ¬(TopologyByExample.HomogeneousSpace (spIJSQOU3SPTHN)) := by
  have h684 : (TopologyByExample.HomogeneousSpace (spIJSQOU3SPTHN)) → (TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1
    let : TopologyByExample.HomogeneousSpace (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN))
  have h673 : ¬(TopologyByExample.HomogeneousSpace (spIJSQOU3SPTHN)) := propLogicHSOW4744KAQM (TopologyByExample.HomogeneousSpace (spIJSQOU3SPTHN)) (TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) factP32CGDEHEFA3 h684
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOMS5D3XOCSCW : ¬(TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN)) := by
  have h686 : (TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN)) → (TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN)) → (TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN))
  have h685 : ¬(TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN)) (TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN)) (TopologyByExample.TorsionHomeomorphismGroup (spIJSQOU3SPTHN)) fact7IMOFWBL3VQP factRTTOJEDLHHAY h686
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factK2ARQ4WOFKML : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spIJSQOU3SPTHN)) := by
  have h688 : (TopologyByExample.StronglyTwoHomogeneousSpace (spIJSQOU3SPTHN)) → (TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN))
  have h687 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spIJSQOU3SPTHN)) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace (spIJSQOU3SPTHN)) (TopologyByExample.StronglyTwoHomogeneousSpace (spIJSQOU3SPTHN)) factOMS5D3XOCSCW h688
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFUZVONU7XCDF : TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN) := by
  have h691 : (((TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN)))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN))))
  have h690 : TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN)) h691
  exact h690
private theorem factUGGQUZ4WWNIF : SecondCountableTopology (spADGBORCD6JT4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.second M.S))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factG7YR4WT25IC5 : FirstCountableTopology (spADGBORCD6JT4) := by
  have h697 : (SecondCountableTopology (spADGBORCD6JT4)) → (FirstCountableTopology (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : SecondCountableTopology (spADGBORCD6JT4) := h1
    exact («conditional_rule.second-countable-implies-first-countable» (X := X) : FirstCountableTopology (spADGBORCD6JT4))
  have h695 : FirstCountableTopology (spADGBORCD6JT4) := propLogicOVQ5B3QYRHE2 (FirstCountableTopology (spADGBORCD6JT4)) (SecondCountableTopology (spADGBORCD6JT4)) factUGGQUZ4WWNIF h697
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDN3PK2BTENXD : LocallyConnectedSpace (spADGBORCD6JT4) := by
  have h699 : (PreirreducibleSpace (spADGBORCD6JT4)) → (LocallyConnectedSpace (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1
    let : PreirreducibleSpace (spADGBORCD6JT4) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (spADGBORCD6JT4))
  have h698 : LocallyConnectedSpace (spADGBORCD6JT4) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spADGBORCD6JT4)) (LocallyConnectedSpace (spADGBORCD6JT4)) factV7HXMA22J6QZ h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVLE6XNQCW4XC : ¬(TopologyByExample.BiconnectedSpace (spADGBORCD6JT4)) := by
  have h700 : (FirstCountableTopology (spADGBORCD6JT4)) → (LocallyConnectedSpace (spADGBORCD6JT4)) → (T1Space (spADGBORCD6JT4)) → (TopologyByExample.BiconnectedSpace (spADGBORCD6JT4)) → (Subsingleton (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2 h3 h4
    let : FirstCountableTopology (spADGBORCD6JT4) := h1
    let : LocallyConnectedSpace (spADGBORCD6JT4) := h2
    let : T1Space (spADGBORCD6JT4) := h3
    let : TopologyByExample.BiconnectedSpace (spADGBORCD6JT4) := h4
    exact («conditional_rule.first-countable-locally-connected-t1-biconnected-implies-subsingleton» (X := X) : Subsingleton (spADGBORCD6JT4))
  have h694 : ¬(TopologyByExample.BiconnectedSpace (spADGBORCD6JT4)) := propLogicGHIM2HO3IRDH (TopologyByExample.BiconnectedSpace (spADGBORCD6JT4)) (FirstCountableTopology (spADGBORCD6JT4)) (LocallyConnectedSpace (spADGBORCD6JT4)) (Subsingleton (spADGBORCD6JT4)) (T1Space (spADGBORCD6JT4)) factG7YR4WT25IC5 factDN3PK2BTENXD factQISSNWEHKZKI factABU7OI5K7FUB h700
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWLOQSJWNUDIC : ¬(TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN)) := by
  have h701 : (((PreconnectedSpace (spADGBORCD6JT4)) → (TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN)) → (TopologyByExample.BiconnectedSpace (spADGBORCD6JT4)))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace (spADGBORCD6JT4)) → (TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN)) → (TopologyByExample.BiconnectedSpace (spADGBORCD6JT4))))
  have h693 : ¬(TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN)) := propLogicTEVUGE4BC52B (TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN)) (TopologyByExample.BiconnectedSpace (spADGBORCD6JT4)) (PreconnectedSpace (spADGBORCD6JT4)) factMNLQZM4PGABL factVLE6XNQCW4XC h701
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMB3WOPVYJC3Y : ¬(Subsingleton (spIJSQOU3SPTHN)) := by
  have h702 : (Subsingleton (spIJSQOU3SPTHN)) → (TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1
    let : Subsingleton (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN))
  have h692 : ¬(Subsingleton (spIJSQOU3SPTHN)) := propLogicBTI3WTX5LYSO (TopologyByExample.BiconnectedSpace (spIJSQOU3SPTHN)) (Subsingleton (spIJSQOU3SPTHN)) factWLOQSJWNUDIC h702
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHHHDO4HPCQMF : ¬(TopologyByExample.UniquelyHomogeneousSpace (spIJSQOU3SPTHN)) := by
  have h703 : (TopologyByExample.UniquelyHomogeneousSpace (spIJSQOU3SPTHN)) → (TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN)) → (Subsingleton (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spIJSQOU3SPTHN) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (spIJSQOU3SPTHN))
  have h689 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spIJSQOU3SPTHN)) := propLogicCEAWPNL42FWE (TopologyByExample.HomeomorphismFixedPointProperty (spIJSQOU3SPTHN)) (Subsingleton (spIJSQOU3SPTHN)) (TopologyByExample.UniquelyHomogeneousSpace (spIJSQOU3SPTHN)) factFUZVONU7XCDF factMB3WOPVYJC3Y h703
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKYIGO357D6C5 : TopologyByExample.FinitelyManyOrbitsSpace (spIJSQOU3SPTHN) := by
  have h705 : ((TopologyByExample.FinitelyManyOrbitsSpace (spIJSQOU3SPTHN)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spIJSQOU3SPTHN)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4)))
  have h704 : TopologyByExample.FinitelyManyOrbitsSpace (spIJSQOU3SPTHN) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spIJSQOU3SPTHN)) (TopologyByExample.FinitelyManyOrbitsSpace (spADGBORCD6JT4)) fact3C6VSPF6PJ2Z h705
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHHW4JABCCXTY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spIJSQOU3SPTHN)) := by
  have h707 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spIJSQOU3SPTHN)) → (TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN))
  have h706 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spIJSQOU3SPTHN)) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace (spIJSQOU3SPTHN)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spIJSQOU3SPTHN)) factP32CGDEHEFA3 h707
  exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEOHC3MJBQAOQ : ¬(TopologyByExample.ScatteredSpace (spADGBORCD6JT4)) := by
  have h712 : (TopologicalSpace.NoetherianSpace (spADGBORCD6JT4)) → (TopologyByExample.ScatteredSpace (spADGBORCD6JT4)) → (Finite (spADGBORCD6JT4)) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spADGBORCD6JT4) := h1
    let : TopologyByExample.ScatteredSpace (spADGBORCD6JT4) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (spADGBORCD6JT4))
  have h711 : ¬(TopologyByExample.ScatteredSpace (spADGBORCD6JT4)) := propLogicHXGCY2TARWSJ (Finite (spADGBORCD6JT4)) (TopologicalSpace.NoetherianSpace (spADGBORCD6JT4)) (TopologyByExample.ScatteredSpace (spADGBORCD6JT4)) fact356Q7KS6PE5H factDG6UUWIYCXRL h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factASL23BZ5V47Y : ¬(TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) := by
  have h713 : ((TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) ↔ (TopologyByExample.ScatteredSpace (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) ↔ (TopologyByExample.ScatteredSpace (spADGBORCD6JT4)))
  have h710 : ¬(TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) (TopologyByExample.ScatteredSpace (spADGBORCD6JT4)) factEOHC3MJBQAOQ h713
  exact h710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factREMNSZ2MVJQX : ¬(DiscreteTopology (spIJSQOU3SPTHN)) := by
  have h714 : (DiscreteTopology (spIJSQOU3SPTHN)) → (TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1
    let : DiscreteTopology (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN))
  have h709 : ¬(DiscreteTopology (spIJSQOU3SPTHN)) := propLogicHSOW4744KAQM (DiscreteTopology (spIJSQOU3SPTHN)) (TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) factASL23BZ5V47Y h714
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factINIKF44ARFES : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spIJSQOU3SPTHN)) := by
  have h715 : (Countable (spIJSQOU3SPTHN)) → (¬(DiscreteTopology (spIJSQOU3SPTHN))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spIJSQOU3SPTHN))) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1 h2
    let : Countable (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spIJSQOU3SPTHN)))
  have h708 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spIJSQOU3SPTHN)) := propLogicIILMPSK7RW6E (Countable (spIJSQOU3SPTHN)) (TopologyByExample.CountableDenseHomogeneousSpace (spIJSQOU3SPTHN)) (DiscreteTopology (spIJSQOU3SPTHN)) factYAIPH4J2CTWV factREMNSZ2MVJQX h715
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2BWRALODFIVH : T0Space (spIJSQOU3SPTHN) := by
  have h718 : ((T0Space (spIJSQOU3SPTHN)) ↔ (T0Space (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (spIJSQOU3SPTHN)) ↔ (T0Space (spADGBORCD6JT4)))
  have h717 : T0Space (spIJSQOU3SPTHN) := propLogicKYWSBY647C7G (T0Space (spIJSQOU3SPTHN)) (T0Space (spADGBORCD6JT4)) fact7AAZFWDNTSB2 h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWXXRDDGIXFEL : CompactSpace (spIJSQOU3SPTHN) := by
  have h721 : ((CompactSpace (spIJSQOU3SPTHN)) ↔ (CompactSpace (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (spIJSQOU3SPTHN)) ↔ (CompactSpace (spADGBORCD6JT4)))
  have h720 : CompactSpace (spIJSQOU3SPTHN) := propLogicKYWSBY647C7G (CompactSpace (spIJSQOU3SPTHN)) (CompactSpace (spADGBORCD6JT4)) factBAI4O5LMW2FX h721
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLNJLSXJSMH2E : ¬(T2Space (spIJSQOU3SPTHN)) := by
  have h722 : (CompactSpace (spIJSQOU3SPTHN)) → (T2Space (spIJSQOU3SPTHN)) → (Countable (spIJSQOU3SPTHN)) → (TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1 h2 h3
    let : CompactSpace (spIJSQOU3SPTHN) := h1
    let : T2Space (spIJSQOU3SPTHN) := h2
    let : Countable (spIJSQOU3SPTHN) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN))
  have h719 : ¬(T2Space (spIJSQOU3SPTHN)) := propLogicHCJW77YT22FH (CompactSpace (spIJSQOU3SPTHN)) (Countable (spIJSQOU3SPTHN)) (TopologyByExample.ScatteredSpace (spIJSQOU3SPTHN)) (T2Space (spIJSQOU3SPTHN)) factWXXRDDGIXFEL factYAIPH4J2CTWV factASL23BZ5V47Y h722
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKWJFKFZ5Q3GE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spIJSQOU3SPTHN)) := by
  have h723 : (T0Space (spIJSQOU3SPTHN)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spIJSQOU3SPTHN)) → (T2Space (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1 h2
    let : T0Space (spIJSQOU3SPTHN) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spIJSQOU3SPTHN) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (spIJSQOU3SPTHN))
  have h716 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spIJSQOU3SPTHN)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (spIJSQOU3SPTHN)) (T0Space (spIJSQOU3SPTHN)) (T2Space (spIJSQOU3SPTHN)) fact2BWRALODFIVH factLNJLSXJSMH2E h723
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSKDNHQLV7FC6 : ¬(Finite (spIJSQOU3SPTHN)) := by
  have h726 : ((Finite (spIJSQOU3SPTHN)) ↔ (Finite (spADGBORCD6JT4))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (spIJSQOU3SPTHN)) ↔ (Finite (spADGBORCD6JT4)))
  have h725 : ¬(Finite (spIJSQOU3SPTHN)) := propLogic65OWCPMFE6TS (Finite (spIJSQOU3SPTHN)) (Finite (spADGBORCD6JT4)) factDG6UUWIYCXRL h726
  exact h725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKT2YCSR5IAEJ : ¬(T1Space (spIJSQOU3SPTHN)) := by
  have h727 : (Countable (spIJSQOU3SPTHN)) → (BaireSpace (spIJSQOU3SPTHN)) → (T1Space (spIJSQOU3SPTHN)) → (TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN)) → (Finite (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1 h2 h3 h4
    let : Countable (spIJSQOU3SPTHN) := h1
    let : BaireSpace (spIJSQOU3SPTHN) := h2
    let : T1Space (spIJSQOU3SPTHN) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (spIJSQOU3SPTHN))
  have h724 : ¬(T1Space (spIJSQOU3SPTHN)) := propLogicZEIZSHAUU2S2 (TopologyByExample.AbelianHomeomorphismGroup (spIJSQOU3SPTHN)) (BaireSpace (spIJSQOU3SPTHN)) (Countable (spIJSQOU3SPTHN)) (Finite (spIJSQOU3SPTHN)) (T1Space (spIJSQOU3SPTHN)) factYAIPH4J2CTWV factKHSDIJINOMQZ fact7IMOFWBL3VQP factSKDNHQLV7FC6 h727
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGIE3YNPK7VLN : TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN) := by
  have h730 : (((TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN)))) := by
    clear * -
    let X : Type _ := spADGBORCD6JT4
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN))))
  have h729 : TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN)) h730
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR2S7POGWCOWU : PreconnectedSpace (spIJSQOU3SPTHN) := by
  have h731 : (TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN)) → (PreconnectedSpace (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (spIJSQOU3SPTHN))
  have h728 : PreconnectedSpace (spIJSQOU3SPTHN) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spIJSQOU3SPTHN)) (TopologyByExample.PathPreconnectedSpace (spIJSQOU3SPTHN)) factGIE3YNPK7VLN h731
  exact h728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNOAUOG4JYJV6 : ¬(TopologicalSpace.MetrizableSpace (spIJSQOU3SPTHN)) := by
  have h733 : (TopologicalSpace.MetrizableSpace (spIJSQOU3SPTHN)) → (T2Space (spIJSQOU3SPTHN)) := by
    clear * -
    let X : Type _ := spIJSQOU3SPTHN
    intro h1
    let : TopologicalSpace.MetrizableSpace (spIJSQOU3SPTHN) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (spIJSQOU3SPTHN))
  have h732 : ¬(TopologicalSpace.MetrizableSpace (spIJSQOU3SPTHN)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (spIJSQOU3SPTHN)) (T2Space (spIJSQOU3SPTHN)) factLNJLSXJSMH2E h733
  exact h732
private theorem factAT4UHJCTHJD6 : TopologyByExample.RigidSpace (spVOCBQYGPFRPF) :=
  propLogic4MJRU2TBKAA2 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factB3BM5OBHFZXW Shared00.factXADWT2GUID4E Shared00.factGSK2PYNYINPS («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRNG5JAPE2NLA : Nonempty (Topology.WithUpper ℕ) := by
  have h739 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h740 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h739
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h740
  have h738 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h739
    let h_nonempty := h740
    exact (inferInstance))
  exact h738
private theorem factNS6TJA5GBDPN : TopologyByExample.FiniteHomeomorphismGroup (spVOCBQYGPFRPF) :=
  have _h737 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h741 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicZF5VVIBR6TYK _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factMRLWKAAAPLYF Shared00.factTS3VGRYKRB63 Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact4BTQAV3FXVIJ : TopologyByExample.CountableHomeomorphismGroup (spVOCBQYGPFRPF) :=
  have _h744 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h745 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factKLZ5NKU754W7 Shared00.factO4F3HPVC3DI7 Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factHZ4AWKW6TLDB : TopologyByExample.AbelianHomeomorphismGroup (spVOCBQYGPFRPF) :=
  have _h748 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h749 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.fact3I7WSCRIXY7S Shared00.factVUS2JXEP5C2Q Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factHZXIPX5HHWFE : TopologyByExample.TorsionHomeomorphismGroup (spVOCBQYGPFRPF) :=
  have _h752 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h753 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicLMLLR55AU2CK _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factYWKN43VUY37S Shared00.factDDGRKHXCHTX2 Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factAVYAV254PGZO : TopologyByExample.CompactOpenHomeoGroup (spVOCBQYGPFRPF) :=
  have _h756 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h757 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.fact6KX7BNVQRFFG Shared00.factEOTKRTHPXSIE Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factQKR6G2UV34GX : ¬(TopologyByExample.HomogeneousSpace (spVOCBQYGPFRPF)) :=
  have _h760 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h761 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.fact6RO6MRN2JPXT Shared00.factYQBSQFWHFF4H («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factA3WCPRWBL6MS : T0Space (spVOCBQYGPFRPF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4D5NKS2MQEVE Shared00.fact6J6AB4EJOSYN («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factPW4RUCOQPFGC : ¬(T1Space (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP4GFTUJCGUGC («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factB7AAPINSRO6C : ¬(TopologyByExample.BihomogeneousSpace (spVOCBQYGPFRPF)) :=
  propLogicNXLAYIACK4BU _ _ _ factA3WCPRWBL6MS factPW4RUCOQPFGC (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spVOCBQYGPFRPF)))
private theorem factGU3GKEOZELIB : ¬(PreconnectedSpace (spVOCBQYGPFRPF)) :=
  have _h771 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h772 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact5YS7EOFLLCDR : ¬(TotallySeparatedSpace (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSGZT52FE7BVT («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factLA3TW5X6MFXK : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spVOCBQYGPFRPF)) :=
  propLogicYFONIEFLNX4A _ _ _ factGU3GKEOZELIB fact5YS7EOFLLCDR (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spVOCBQYGPFRPF)) (h2 := h2))
private theorem factAOCVVKPHIUMQ : ¬(DiscreteTopology (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEP43X7FUS7WX («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factYZ46E3LHBPUF : ¬(TopologyByExample.UniquelyHomogeneousSpace (spVOCBQYGPFRPF)) :=
  propLogicLWJE4IVQAAPA _ _ _ factGU3GKEOZELIB factAOCVVKPHIUMQ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spVOCBQYGPFRPF)) (h2 := h2))
private theorem fact4EKTBO3QIGUW : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spVOCBQYGPFRPF)) :=
  have _h782 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h783 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factB3BM5OBHFZXW Shared00.fact4SQXT4WFTJOB («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factHMV2HU54U6EI : ¬(TopologyByExample.OpenOrbitsSpace (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOBPQDXOOEFL7 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factG7WICEYQ276G : TopologyByExample.HomeomorphismFixedPointProperty (spVOCBQYGPFRPF) :=
  have _h788 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h789 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factIAYDB5YFQDPC : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDXAEVN2CUJIK («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factRVMS3TGJW6T3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVOCBQYGPFRPF)) :=
  propLogicKNQCX7CQS3S3 _ _ _ _ _ _ _ Shared00.factOKPNDP4FG3A3 Shared00.factRZWHITGI7DSG Shared00.factG53ZYRBW6B3R Shared00.factEP43X7FUS7WX («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact6CSV2TPW4TDD : ¬(CompletelyRegularSpace (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factANESE6XELUI2 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factVMRBAJLIGH3C : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVOCBQYGPFRPF)) :=
  propLogicHSOW4744KAQM _ _ fact6CSV2TPW4TDD (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spVOCBQYGPFRPF)))
private theorem factYSH53RIMWZ57 : ¬(T2Space (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDTRVG5C5L56X («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factT44KVLMNFRQO : CompactSpace (spVOCBQYGPFRPF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factUWJ5QALIGAHT Shared00.factE6JDVBMRUZZL («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factRG73BAATNBHA : ¬(TopologicalSpace.MetrizableSpace (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZ5MJHZ4BVFKG («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem factS5KSMN3SKKPJ : ¬(Finite (spVOCBQYGPFRPF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factCBIGCUGCEZEU («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨factQ4EWCHLCQ4ID, factFSTRYZSOKFV3, factCV6FEQQFH7XX, fact7M6WHVJJ2HWS, factC2BPIIS45OVR, factZJ3KCVIMI5A5, Shared00.factC6Y36MNIEWSJ, Shared00.fact2H7TOVOJAFFH, Shared00.factXDITB54EFPHH, factV6U5BEPJNLIO, Shared00.factM4ZBDAXZEQQY, Shared00.fact5L7VLO3FQXPZ, Shared00.factKLRCSTY7PWCG, Shared00.factW7LCEOYD2LWT, Shared00.factCQWQVR4B5RDS, factZUEKFHXYPUUG, Shared00.factSLNXFEIEW5TO, Shared00.fact5UOXRVU5EYUJ, fact3OMUMSVLVNQ6, factPN7ZMUWOE37F, Shared00.factRLBLHAQRHPYU, factJYDSO5MIHKXQ, factA2EJOJKMBCYB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false factQ4EWCHLCQ4ID) (dec_false factFSTRYZSOKFV3) (dec_false factCV6FEQQFH7XX) (dec_false fact7M6WHVJJ2HWS) (dec_false factC2BPIIS45OVR) (dec_false factZJ3KCVIMI5A5) (dec_true Shared00.factC6Y36MNIEWSJ) (dec_true Shared00.fact2H7TOVOJAFFH) (dec_true Shared00.factXDITB54EFPHH) (dec_false factV6U5BEPJNLIO) (dec_true Shared00.factM4ZBDAXZEQQY) (dec_true Shared00.fact5L7VLO3FQXPZ) (dec_false Shared00.factKLRCSTY7PWCG) (dec_true Shared00.factW7LCEOYD2LWT) (dec_true Shared00.factCQWQVR4B5RDS) (dec_false factZUEKFHXYPUUG) (dec_true Shared00.factSLNXFEIEW5TO) (dec_false Shared00.fact5UOXRVU5EYUJ) (dec_false fact3OMUMSVLVNQ6) (dec_true factPN7ZMUWOE37F) (dec_false Shared00.factRLBLHAQRHPYU) (dec_false factJYDSO5MIHKXQ) (dec_false factA2EJOJKMBCYB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, Shared00.factIW6MV2RDQ7H2, realises4⟩
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨factKVZYTG5BPQGT, fact2CETAXIP6UJV, factTERJYEJXVODY, fact7Y6QEM4YKDZP, factQJBOJONHV6PR, factRVO4HR4FUZVT, factIRMVLRGP4XHH, factCHNUI6Q3HAN3, factQXSD6XP7ODFP, factEBXG6DDRI5HK, factJX7NETZE45DT, factSEJJBNTGHRKK, factRM37QVHJLTIX, factBW5AC2VPIGY2, factJCEBDQ4ON5VU, factRYBHJACXKJPP, fact3VXDTSFHJJO3, factFJR63YRR3QDS, factVBONXKV6KFI6, factX5L76W6PFZST, factDDHX47JOJ4UB, factX5TZ4XDJTGTY, factW4LJLIGK3HRW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false factKVZYTG5BPQGT) (dec_false fact2CETAXIP6UJV) (dec_false factTERJYEJXVODY) (dec_false fact7Y6QEM4YKDZP) (dec_false factQJBOJONHV6PR) (dec_true factRVO4HR4FUZVT) (dec_true factIRMVLRGP4XHH) (dec_true factCHNUI6Q3HAN3) (dec_true factQXSD6XP7ODFP) (dec_false factEBXG6DDRI5HK) (dec_true factJX7NETZE45DT) (dec_true factSEJJBNTGHRKK) (dec_false factRM37QVHJLTIX) (dec_true factBW5AC2VPIGY2) (dec_false factJCEBDQ4ON5VU) (dec_false factRYBHJACXKJPP) (dec_true fact3VXDTSFHJJO3) (dec_false factFJR63YRR3QDS) (dec_true factVBONXKV6KFI6) (dec_true factX5L76W6PFZST) (dec_false factDDHX47JOJ4UB) (dec_false factX5TZ4XDJTGTY) (dec_false factW4LJLIGK3HRW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, factPB6WJRHL67RS, realises24⟩
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨Shared00.factGSK2PYNYINPS, Shared00.factTS3VGRYKRB63, Shared00.factO4F3HPVC3DI7, Shared00.factVUS2JXEP5C2Q, Shared00.factDDGRKHXCHTX2, Shared00.factEOTKRTHPXSIE, factHU4HGPS3VDLN, factQANR75IOUTVO, factBVCAF376336D, factPKHJJ4LDWLQK, Shared00.fact4SQXT4WFTJOB, Shared00.factOBPQDXOOEFL7, Shared00.factZKXEGNCDF6AW, Shared00.factDXAEVN2CUJIK, Shared00.factACBSICKPYI5M, factDGPLKWEZ6A4Y, Shared00.factP4GFTUJCGUGC, Shared00.factDTRVG5C5L56X, Shared00.factE6JDVBMRUZZL, fact7QWKMJINWIVC, Shared00.factZ5MJHZ4BVFKG, Shared00.factEP43X7FUS7WX, Shared00.factCBIGCUGCEZEU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true Shared00.factGSK2PYNYINPS) (dec_true Shared00.factTS3VGRYKRB63) (dec_true Shared00.factO4F3HPVC3DI7) (dec_true Shared00.factVUS2JXEP5C2Q) (dec_true Shared00.factDDGRKHXCHTX2) (dec_true Shared00.factEOTKRTHPXSIE) (dec_false factHU4HGPS3VDLN) (dec_false factQANR75IOUTVO) (dec_false factBVCAF376336D) (dec_false factPKHJJ4LDWLQK) (dec_false Shared00.fact4SQXT4WFTJOB) (dec_false Shared00.factOBPQDXOOEFL7) (dec_true Shared00.factZKXEGNCDF6AW) (dec_false Shared00.factDXAEVN2CUJIK) (dec_false Shared00.factACBSICKPYI5M) (dec_false factDGPLKWEZ6A4Y) (dec_false Shared00.factP4GFTUJCGUGC) (dec_false Shared00.factDTRVG5C5L56X) (dec_true Shared00.factE6JDVBMRUZZL) (dec_true fact7QWKMJINWIVC) (dec_false Shared00.factZ5MJHZ4BVFKG) (dec_false Shared00.factEP43X7FUS7WX) (dec_false Shared00.factCBIGCUGCEZEU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, Shared00.fact6J6AB4EJOSYN, realises49⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨factRJXQ4QXWT2GR, fact74EW664QFB4V, factZEZA7JPJMKHL, factOBI5Z35CEISO, factZ76TIKT2MVR6, factHTJFVDJODHQK, factAE4PIKZQWJMR, factMOCB4DKMTWJ7, factCRX3PCTMV6PP, factJFI3BDEVTFOT, factYWGL7SMJVLAO, factBAYDQJFE5DEU, factXIVVV2JB7AHF, factAYX2XTMBAKFD, factAT75OXALHWHL, factZTWPEEAF7CU5, factRQXZIEOGRAMK, factNP6M5ZSA6SRQ, factMS7VF33GPDK6, factTVRS6PS6EXRA, factBYFXTDCA47FP, fact7HCPNNYAUWAL, fact5POLFBFK34TA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false factRJXQ4QXWT2GR) (dec_false fact74EW664QFB4V) (dec_false factZEZA7JPJMKHL) (dec_false factOBI5Z35CEISO) (dec_false factZ76TIKT2MVR6) (dec_false factHTJFVDJODHQK) (dec_false factAE4PIKZQWJMR) (dec_false factMOCB4DKMTWJ7) (dec_false factCRX3PCTMV6PP) (dec_false factJFI3BDEVTFOT) (dec_true factYWGL7SMJVLAO) (dec_false factBAYDQJFE5DEU) (dec_true factXIVVV2JB7AHF) (dec_false factAYX2XTMBAKFD) (dec_true factAT75OXALHWHL) (dec_false factZTWPEEAF7CU5) (dec_false factRQXZIEOGRAMK) (dec_false factNP6M5ZSA6SRQ) (dec_true factMS7VF33GPDK6) (dec_true factTVRS6PS6EXRA) (dec_false factBYFXTDCA47FP) (dec_false fact7HCPNNYAUWAL) (dec_false fact5POLFBFK34TA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, factWZDXEPQLPVAC, realises60⟩
-- 00110110011100001011000: incidence-abelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) := ⟨factBWGVHRON5B7C, factX7TEKYH4K2AQ, factZ3MUY5C7AO6W, factRSB5F4PKFEQR, factK3IOY2SET3PY, factBFAJSVD6RVZV, factPG5LN7LCIOAH, factDOZFBH5SYWP3, factERNIGQKM6TX6, factLL35DEHZTFTT, fact3C6VSPF6PJ2Z, factLO4LHCP6KMZP, factOV26A2HGMSMX, factQW3RQH6CHUD7, fact6S5PEVKQVXTB, fact4K3XBZ73AM7H, factQISSNWEHKZKI, factZUSULWBCUFTU, factBAI4O5LMW2FX, factMNLQZM4PGABL, factQG5JMANHLWGR, factD4IJRGLCIYQC, factDG6UUWIYCXRL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic) = (fun i ↦ (855660 : Nat).testBit i.val) :=
  Core.mk_realises 855660 (dec_false factBWGVHRON5B7C) (dec_false factX7TEKYH4K2AQ) (dec_true factZ3MUY5C7AO6W) (dec_true factRSB5F4PKFEQR) (dec_false factK3IOY2SET3PY) (dec_true factBFAJSVD6RVZV) (dec_true factPG5LN7LCIOAH) (dec_false factDOZFBH5SYWP3) (dec_false factERNIGQKM6TX6) (dec_true factLL35DEHZTFTT) (dec_true fact3C6VSPF6PJ2Z) (dec_true factLO4LHCP6KMZP) (dec_false factOV26A2HGMSMX) (dec_false factQW3RQH6CHUD7) (dec_false fact6S5PEVKQVXTB) (dec_false fact4K3XBZ73AM7H) (dec_true factQISSNWEHKZKI) (dec_false factZUSULWBCUFTU) (dec_true factBAI4O5LMW2FX) (dec_true factMNLQZM4PGABL) (dec_false factQG5JMANHLWGR) (dec_false factD4IJRGLCIYQC) (dec_false factDG6UUWIYCXRL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic), inferInstance, fact7AAZFWDNTSB2, realises79⟩
-- 00000000001000101000000: sum(alexandroff-duplicate-cantor, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨factLVCLEAVY6GDI, factSNZC72CVPINU, fact66JVWLD2K443, factCSWV2ZXMTM2V, factVTQKBIOF34XQ, factHNSPUJ6J32HY, factMS64DLLI5SQF, factYR3WFDUA2VJA, factSKYCVGC4WNSJ, factLC5GTCJCTOFT, factS5OCM4KGF67R, factP2BQKAG6QKQT, factHWRYL4KG7352, factH362U56S52HE, factIU5MDGUNYP5S, factCEMLJGMUD34S, factBJ32GF4DOFWD, factE4STO4FRRIPV, factJXID4HNZ3F5L, factG6G2H7GEYPE2, factAIW3CP7QH2PE, factJJZIUOJNVZTM, factGMDDHDN6TXES⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (82944 : Nat).testBit i.val) :=
  Core.mk_realises 82944 (dec_false factLVCLEAVY6GDI) (dec_false factSNZC72CVPINU) (dec_false fact66JVWLD2K443) (dec_false factCSWV2ZXMTM2V) (dec_false factVTQKBIOF34XQ) (dec_false factHNSPUJ6J32HY) (dec_false factMS64DLLI5SQF) (dec_false factYR3WFDUA2VJA) (dec_false factSKYCVGC4WNSJ) (dec_false factLC5GTCJCTOFT) (dec_true factS5OCM4KGF67R) (dec_false factP2BQKAG6QKQT) (dec_false factHWRYL4KG7352) (dec_false factH362U56S52HE) (dec_true factIU5MDGUNYP5S) (dec_false factCEMLJGMUD34S) (dec_true factBJ32GF4DOFWD) (dec_false factE4STO4FRRIPV) (dec_false factJXID4HNZ3F5L) (dec_false factG6G2H7GEYPE2) (dec_false factAIW3CP7QH2PE) (dec_false factJJZIUOJNVZTM) (dec_false factGMDDHDN6TXES)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (82944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, factLX7UQ7BW6AQ4, realises96⟩
-- 00000000001010001000000: sum(cofinite-naturals, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨factX6DJSFZDLQ22, factIU56WELID2KJ, factJUVTWCGJDMGK, factS2CDJBSMRKXC, factOHALQGJBGAJA, factKUEDG4L4XG43, factBXML6JDC2FWF, factKDSB6374YO7G, factTMMG33QK4NCE, factWXZHYZKLU6DL, factMGLQU2BMKQVH, factAILSYX22765J, fact3QO5H3TAMLLU, factF5HZUTKIVSMS, factO6IBJE5XPTP3, factKBFJM5LC2AGS, factZE4ZV7GGO3YI, factJV72D4JMHO6H, factWJXFNPOQKOWY, factETFUW7PZECO2, factX2BEMCJCDCHO, factF6IJFFK4YWJN, factXSECVWFXTUKP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (70656 : Nat).testBit i.val) :=
  Core.mk_realises 70656 (dec_false factX6DJSFZDLQ22) (dec_false factIU56WELID2KJ) (dec_false factJUVTWCGJDMGK) (dec_false factS2CDJBSMRKXC) (dec_false factOHALQGJBGAJA) (dec_false factKUEDG4L4XG43) (dec_false factBXML6JDC2FWF) (dec_false factKDSB6374YO7G) (dec_false factTMMG33QK4NCE) (dec_false factWXZHYZKLU6DL) (dec_true factMGLQU2BMKQVH) (dec_false factAILSYX22765J) (dec_true fact3QO5H3TAMLLU) (dec_false factF5HZUTKIVSMS) (dec_false factO6IBJE5XPTP3) (dec_false factKBFJM5LC2AGS) (dec_true factZE4ZV7GGO3YI) (dec_false factJV72D4JMHO6H) (dec_false factWJXFNPOQKOWY) (dec_false factETFUW7PZECO2) (dec_false factX2BEMCJCDCHO) (dec_false factF6IJFFK4YWJN) (dec_false factXSECVWFXTUKP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70656 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)), inferInstance, factSYGXUAHRRNWQ, realises101⟩
-- 00000000001101001000000: sum(baire-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (T1Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) := ⟨factXAXTEVVAROJZ, factIXZTQJ62KNZ6, factW4K6IVEOZ6AO, factUQKPV6ONKVMG, fact5DYVA4TGA6UU, factAYK33XCG7E4A, fact7QW4EOU4TINA, factQBNGZB46Z6RK, factDTFBEFN3LA4B, factCWOTVOZHYBGS, factQXYO3BNUM4KD, fact44EP6VWCZSX5, factLZGC7VZJJ3WD, factNRISCKHRYAK7, factNBFSQ3B3SPLH, factR33VGVUYS7EI, fact4SNWH53UQAVU, factE7ZVQTPBWHYX, factVETNTYUC5WDV, factRC4T26ZN24YJ, factDY6AI3HFQEFS, fact4RUTIYZHRYFR, fact5TZBLJH2SF66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (76800 : Nat).testBit i.val) :=
  Core.mk_realises 76800 (dec_false factXAXTEVVAROJZ) (dec_false factIXZTQJ62KNZ6) (dec_false factW4K6IVEOZ6AO) (dec_false factUQKPV6ONKVMG) (dec_false fact5DYVA4TGA6UU) (dec_false factAYK33XCG7E4A) (dec_false fact7QW4EOU4TINA) (dec_false factQBNGZB46Z6RK) (dec_false factDTFBEFN3LA4B) (dec_false factCWOTVOZHYBGS) (dec_true factQXYO3BNUM4KD) (dec_true fact44EP6VWCZSX5) (dec_false factLZGC7VZJJ3WD) (dec_true factNRISCKHRYAK7) (dec_false factNBFSQ3B3SPLH) (dec_false factR33VGVUYS7EI) (dec_true fact4SNWH53UQAVU) (dec_false factE7ZVQTPBWHYX) (dec_false factVETNTYUC5WDV) (dec_false factRC4T26ZN24YJ) (dec_false factDY6AI3HFQEFS) (dec_false fact4RUTIYZHRYFR) (dec_false fact5TZBLJH2SF66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76800 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)), inferInstance, factMFZNN2IBQURP, realises108⟩
-- 00000000001111101000000: sum(cocountable-reals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)))) := ⟨factN3F3YWU5XR2P, factNY5L6NH6OTKU, factDWIC6PD4SMBW, factWM3TFZTEP3T2, factLCZNVRY7VY5S, factDASIV7IMC5W3, factEVMBDCXI325I, factOAPFDLHGZF25, factODPEHYHSXXBB, factQGAFJOVAIJL3, factJ5GF73NQP6EL, factRAVJU5MMCEOR, factCC7X5RMVJIR3, factKQLAGWJ4OD7S, factTEDFZDQESDR6, factNXDVTK7HZH2H, factY4VZ3XQUOESO, factIA4DD4NDT6AP, factX2SBLQYPCSTX, factAWDYNBI4BFXR, factY6QZKTJXLOZK, factPVSJZMTHB4BW, factQTJADFYQJVMW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)) = (fun i ↦ (97280 : Nat).testBit i.val) :=
  Core.mk_realises 97280 (dec_false factN3F3YWU5XR2P) (dec_false factNY5L6NH6OTKU) (dec_false factDWIC6PD4SMBW) (dec_false factWM3TFZTEP3T2) (dec_false factLCZNVRY7VY5S) (dec_false factDASIV7IMC5W3) (dec_false factEVMBDCXI325I) (dec_false factOAPFDLHGZF25) (dec_false factODPEHYHSXXBB) (dec_false factQGAFJOVAIJL3) (dec_true factJ5GF73NQP6EL) (dec_true factRAVJU5MMCEOR) (dec_true factCC7X5RMVJIR3) (dec_true factKQLAGWJ4OD7S) (dec_true factTEDFZDQESDR6) (dec_false factNXDVTK7HZH2H) (dec_true factY4VZ3XQUOESO) (dec_false factIA4DD4NDT6AP) (dec_false factX2SBLQYPCSTX) (dec_false factAWDYNBI4BFXR) (dec_false factY6QZKTJXLOZK) (dec_false factPVSJZMTHB4BW) (dec_false factQTJADFYQJVMW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (97280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Unit)), inferInstance, factQRJALTYE2B4L, realises117⟩
-- 00000100001000101010000: sum(cofinite-naturals, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨factG7URXPWOPXYB, fact5KTZYF45ILYK, factUHSWQCRI6EBE, factR44FJC47SBD4, factFEFO6RPAOVNC, fact4N44THHPW6IE, factZ6MSB2PZBM4I, factHXPE57GAQMME, factHBOL7MTBMNEL, factWD7JDERWNVIB, factHAXIU44PR2GG, factOV274SPKTIDT, fact6IGMLVTDTSV2, factPRMEJYXWPAKD, factOFLE7U2LZFUJ, factPIHSW2272GOV, factAIO47TIX6YJR, factCH2RUWVNGAYS, factVUV3D4HXRJW2, fact3KILMMEYA5UT, factBBLUEFY6ADSE, factY7MMRITLYJSB, factBYUL2YL2QXWB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (345120 : Nat).testBit i.val) :=
  Core.mk_realises 345120 (dec_false factG7URXPWOPXYB) (dec_false fact5KTZYF45ILYK) (dec_false factUHSWQCRI6EBE) (dec_false factR44FJC47SBD4) (dec_false factFEFO6RPAOVNC) (dec_true fact4N44THHPW6IE) (dec_false factZ6MSB2PZBM4I) (dec_false factHXPE57GAQMME) (dec_false factHBOL7MTBMNEL) (dec_false factWD7JDERWNVIB) (dec_true factHAXIU44PR2GG) (dec_false factOV274SPKTIDT) (dec_false fact6IGMLVTDTSV2) (dec_false factPRMEJYXWPAKD) (dec_true factOFLE7U2LZFUJ) (dec_false factPIHSW2272GOV) (dec_true factAIO47TIX6YJR) (dec_false factCH2RUWVNGAYS) (dec_true factVUV3D4HXRJW2) (dec_false fact3KILMMEYA5UT) (dec_false factBBLUEFY6ADSE) (dec_false factY7MMRITLYJSB) (dec_false factBYUL2YL2QXWB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (345120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, factXXFLF335EAKK, realises141⟩
-- 00000100001101001010000: sum(cofinite-naturals, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨factOCZXYZ7IKROK, factJFLTJIXDJUGN, factUYND7ZHS3Z4F, factGRFWQGWIRQUT, factH76ZMKQT7Z7G, fact7HMIDWR7KTQK, factZ5DKW3ZDKGEH, factH275322OE3TX, factQI7J5VGLRHZT, factAASNGFTQVGAC, factBNGTZJFWFM2P, factTE5RLXR5G652, factQOY7RTKQUZ4G, factPGOZHBZKJWHU, factTVKFWGSDSVDR, fact2DXGJPAQDHU3, factLICI4GHKFD7J, factKJZTM7WEG2IC, fact3QTT2VAYRPHP, fact26HAD7BE4KVI, factFI6QMINDEYUK, factQJW6VUWSJRRU, factISFCPYHPLNCW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (338976 : Nat).testBit i.val) :=
  Core.mk_realises 338976 (dec_false factOCZXYZ7IKROK) (dec_false factJFLTJIXDJUGN) (dec_false factUYND7ZHS3Z4F) (dec_false factGRFWQGWIRQUT) (dec_false factH76ZMKQT7Z7G) (dec_true fact7HMIDWR7KTQK) (dec_false factZ5DKW3ZDKGEH) (dec_false factH275322OE3TX) (dec_false factQI7J5VGLRHZT) (dec_false factAASNGFTQVGAC) (dec_true factBNGTZJFWFM2P) (dec_true factTE5RLXR5G652) (dec_false factQOY7RTKQUZ4G) (dec_true factPGOZHBZKJWHU) (dec_false factTVKFWGSDSVDR) (dec_false fact2DXGJPAQDHU3) (dec_true factLICI4GHKFD7J) (dec_false factKJZTM7WEG2IC) (dec_true fact3QTT2VAYRPHP) (dec_false fact26HAD7BE4KVI) (dec_false factFI6QMINDEYUK) (dec_false factQJW6VUWSJRRU) (dec_false factISFCPYHPLNCW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (338976 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, factOVJVHRCJ2DR4, realises156⟩
-- 00110100001010000011000: closed-extension(incidence-abelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) := ⟨fact426ZQYD3PABJ, factMUWEFW2BNYQY, fact3YLSZ55Z6A7G, fact7IMOFWBL3VQP, factRTTOJEDLHHAY, factANDYFR4XB7PU, factFJE64A3KFTNM, factOMS5D3XOCSCW, factK2ARQ4WOFKML, factHHHDO4HPCQMF, factKYIGO357D6C5, factP32CGDEHEFA3, factFUZVONU7XCDF, factHHW4JABCCXTY, factINIKF44ARFES, factKWJFKFZ5Q3GE, factKT2YCSR5IAEJ, factLNJLSXJSMH2E, factWXXRDDGIXFEL, factR2S7POGWCOWU, factNOAUOG4JYJV6, factREMNSZ2MVJQX, factSKDNHQLV7FC6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) = (fun i ↦ (791596 : Nat).testBit i.val) :=
  Core.mk_realises 791596 (dec_false fact426ZQYD3PABJ) (dec_false factMUWEFW2BNYQY) (dec_true fact3YLSZ55Z6A7G) (dec_true fact7IMOFWBL3VQP) (dec_false factRTTOJEDLHHAY) (dec_true factANDYFR4XB7PU) (dec_false factFJE64A3KFTNM) (dec_false factOMS5D3XOCSCW) (dec_false factK2ARQ4WOFKML) (dec_false factHHHDO4HPCQMF) (dec_true factKYIGO357D6C5) (dec_false factP32CGDEHEFA3) (dec_true factFUZVONU7XCDF) (dec_false factHHW4JABCCXTY) (dec_false factINIKF44ARFES) (dec_false factKWJFKFZ5Q3GE) (dec_false factKT2YCSR5IAEJ) (dec_false factLNJLSXJSMH2E) (dec_true factWXXRDDGIXFEL) (dec_true factR2S7POGWCOWU) (dec_false factNOAUOG4JYJV6) (dec_false factREMNSZ2MVJQX) (dec_false factSKDNHQLV7FC6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791596 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)), inferInstance, fact2BWRALODFIVH, realises175⟩
-- 11111100000010000010000: sum(one-point-space, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℕ)))) := ⟨factAT4UHJCTHJD6, factNS6TJA5GBDPN, fact4BTQAV3FXVIJ, factHZ4AWKW6TLDB, factHZXIPX5HHWFE, factAVYAV254PGZO, factQKR6G2UV34GX, factB7AAPINSRO6C, factLA3TW5X6MFXK, factYZ46E3LHBPUF, fact4EKTBO3QIGUW, factHMV2HU54U6EI, factG7WICEYQ276G, factIAYDB5YFQDPC, factRVMS3TGJW6T3, factVMRBAJLIGH3C, factPW4RUCOQPFGC, factYSH53RIMWZ57, factT44KVLMNFRQO, factGU3GKEOZELIB, factRG73BAATNBHA, factAOCVVKPHIUMQ, factS5KSMN3SKKPJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266303 : Nat).testBit i.val) :=
  Core.mk_realises 266303 (dec_true factAT4UHJCTHJD6) (dec_true factNS6TJA5GBDPN) (dec_true fact4BTQAV3FXVIJ) (dec_true factHZ4AWKW6TLDB) (dec_true factHZXIPX5HHWFE) (dec_true factAVYAV254PGZO) (dec_false factQKR6G2UV34GX) (dec_false factB7AAPINSRO6C) (dec_false factLA3TW5X6MFXK) (dec_false factYZ46E3LHBPUF) (dec_false fact4EKTBO3QIGUW) (dec_false factHMV2HU54U6EI) (dec_true factG7WICEYQ276G) (dec_false factIAYDB5YFQDPC) (dec_false factRVMS3TGJW6T3) (dec_false factVMRBAJLIGH3C) (dec_false factPW4RUCOQPFGC) (dec_false factYSH53RIMWZ57) (dec_true factT44KVLMNFRQO) (dec_false factGU3GKEOZELIB) (dec_false factRG73BAATNBHA) (dec_false factAOCVVKPHIUMQ) (dec_false factS5KSMN3SKKPJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266303 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℕ)), inferInstance, factA3WCPRWBL6MS, realises182⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
