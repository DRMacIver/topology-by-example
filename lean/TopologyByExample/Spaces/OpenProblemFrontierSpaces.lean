/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint
public import TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact
public import TopologyByExample.Spaces.CoSober.VanDouwen
public import TopologyByExample.Spaces.CountableCofinalityOrdinals
public import TopologyByExample.Spaces.Kulesza.Metrizable
public import TopologyByExample.Spaces.Kulesza.NotClopenSeparated
public import TopologyByExample.Spaces.Kulesza.Orderable
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Spaces.MooreLSpace.Walks
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Theorems.ScottBoolBridge
public import TopologyByExample.Theorems.ScottBridge
public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
public import TopologyByExample.Spaces.VanMillPolBaire.Product
public import TopologyByExample.Spaces.SeqCompactNonUrysohn
public import TopologyByExample.Spaces.UncountableJohnstone
public import TopologyByExample.Theorems.WellFilteredBridge
public import TopologyByExample.Spaces.LexOmegaOneIntTop
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.VanDouwenProperties

/-!
# Canonical spaces integrated from solved frontier and sharpness open problems

This module exposes canonical space types and verified property declarations from solved open
problems in `TopologyByExample.OpenProblems.Solutions`:

1. `MooreZfcLSpace`: Moore's ZFC L-space (`TBE-OP-4824`) — perfectly normal, hereditarily
   Lindelöf, not separable.
2. `CountableCofinalityOrdinalsSpace`: ordinals `≤ ω₁ · ω` of countable cofinality
   (`TBE-OP-4831`, `TBE-OP-4833`) — Hausdorff, completely normal, sequentially compact, not weakly
   locally compact.
3. `SeqCompactTychonoffCorkscrew`: sequentially compact Tychonoff corkscrew (`TBE-OP-4834`,
   `TBE-OP-4869`) — regular, `T₁`, sequentially compact, not completely regular.
4. `SigmaProductCantorCubePowersetReals`: σ-product of `2^(Set ℝ)` (`TBE-OP-4852`, `TBE-OP-4859`,
   `TBE-OP-4860`) — Hausdorff, ccc, Fréchet–Urysohn, cardinality and weight exceeding `𝔠`.
5. `LexOmegaOneIntTop`: lexicographic `ω₁ × ℤ` with top point (`TBE-OP-4855`) — linearly
   orderable, hereditarily paracompact, not first countable.
6. `KuleszaSpace`: Kulesza's space (`TBE-OP-4856`) — metrizable, zero-dimensional, not linearly
   orderable.
7. `DeletedRatNiemytzkiCorkscrew` (`TBE-OP-4861`, `TBE-OP-4868`) — regular, Hausdorff, separable,
   first countable, not completely regular.
8. `SeqCompactNonUrysohnHausdorff`: `ω₁ × (ℕ ∪ {∞})` with two poles (`TBE-OP-4873`,
   `TBE-OP-4874`) — Hausdorff, sequentially compact, not Urysohn.
9. `vanDouwen_kcSpace`: KC property for existing `van-douwen-space` (`TBE-OP-4893`).
10. `UncountableJohnstoneDcpo`: `ω₁`-variant of Johnstone's dcpo (`TBE-OP-0427`, `TBE-OP-4897`) —
    `T₀`, well-filtered, Scott space, not sober.
11. `CompleteQBranchingTree`: complete `ℚ`-branching metric tree (`TBE-OP-4904`, `TBE-OP-4906`) —
    Polish, nowhere locally compact, not σ-compact, fixed-point property.
12. `CompactT1HomogeneousNonBihomogeneousInt`: compact `T₁` homogeneous non-bihomogeneous space on
    `ℤ` (`TBE-OP-4927`).
13. `VanMillPolBaireSpace`: van Mill–Pol Baire space whose countable power is not Baire
    (`TBE-OP-4934`, `TBE-OP-4937`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.OpenProblemFrontierSpaces

/-! ### 1. Moore's ZFC L-space (TBE-OP-4824) -/

/-- The chosen `ℤ`-independent family of points on the circle used in Moore's ZFC L-space. -/
def mooreZ : OmegaOne → AddCircle (1 : ℝ) :=
  MooreLSpace.exists_linearIndependent_omegaOne.choose

theorem mooreZ_linearIndependent : LinearIndependent ℤ mooreZ :=
  MooreLSpace.exists_linearIndependent_omegaOne.choose_spec

/-- Moore's ZFC L-space. -/
abbrev MooreZfcLSpace : Type :=
  MooreLSpace.MooreSpace mooreZ
    (MooreLSpace.osc TopologyByExample.OmegaOne.coherentSeq MooreLSpace.lowerTrace)

/-- Moore's ZFC L-space is regular. -/
theorem mooreZfcLSpace_regular : RegularSpace MooreZfcLSpace := inferInstance

/-- Moore's ZFC L-space is hereditarily Lindelöf. -/
theorem mooreZfcLSpace_hereditarilyLindelof : HereditarilyLindelofSpace MooreZfcLSpace :=
  MooreLSpace.hereditarilyLindelofSpace mooreZ _ mooreZ_linearIndependent
    (MooreLSpace.oscHypothesis_of _ _ MooreLSpace.coherentFTO_coherentSeq
      MooreLSpace.lowerTraceAxioms)
    MooreLSpace.uniformKronecker

/-- Moore's ZFC L-space is perfectly normal. -/
theorem mooreZfcLSpace_perfectlyNormal : PerfectlyNormalSpace MooreZfcLSpace :=
  (MooreLSpace.perfectlyNormal_not_separable_lindelof mooreZ _ mooreZ_linearIndependent
    (MooreLSpace.oscHypothesis_of _ _ MooreLSpace.coherentFTO_coherentSeq
      MooreLSpace.lowerTraceAxioms)
    MooreLSpace.uniformKronecker).1

/-- Moore's ZFC L-space is not separable. -/
theorem mooreZfcLSpace_not_separable : ¬ SeparableSpace MooreZfcLSpace :=
  (MooreLSpace.perfectlyNormal_not_separable_lindelof mooreZ _ mooreZ_linearIndependent
    (MooreLSpace.oscHypothesis_of _ _ MooreLSpace.coherentFTO_coherentSeq
      MooreLSpace.lowerTraceAxioms)
    MooreLSpace.uniformKronecker).2.1

/-- Moore's ZFC L-space is nonempty. -/
theorem mooreZfcLSpace_nonempty : Nonempty MooreZfcLSpace := ⟨⟨(⊥ : OmegaOne)⟩⟩

/-! ### 2. Countable-cofinality ordinals ≤ ω₁ · ω (TBE-OP-4831, TBE-OP-4833) -/

/-- The ordinals `α ≤ ω₁ · ω` of countable cofinality. -/
abbrev CountableCofinalityOrdinalsSpace : Type := CountableCofinalityOrdinals.Space

instance : Nonempty CountableCofinalityOrdinalsSpace :=
  ⟨CountableCofinalityOrdinals.homeomorph.symm ⟨0, zero_le, by simp⟩⟩

/-- `CountableCofinalityOrdinalsSpace` is not weakly locally compact. -/
theorem countableCofinalityOrdinals_not_wlc :
    ¬ WeaklyLocallyCompactSpace CountableCofinalityOrdinalsSpace :=
  CountableCofinalityOrdinals.not_weaklyLocallyCompactSpace

/-! ### 3. Sequentially compact Tychonoff corkscrew (TBE-OP-4834, TBE-OP-4869) -/

/-- The sequentially compact Tychonoff corkscrew. -/
abbrev SeqCompactTychonoffCorkscrew : Type :=
  RegularNotCompletelyRegular.SquareCorkscrew.Corkscrew

/-- `SeqCompactTychonoffCorkscrew` is regular. -/
theorem seqCompactTychonoffCorkscrew_regular : RegularSpace SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.regularSpace

/-- `SeqCompactTychonoffCorkscrew` is sequentially compact. -/
theorem seqCompactTychonoffCorkscrew_seqCompact : SeqCompactSpace SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.seqCompactSpace

/-- `SeqCompactTychonoffCorkscrew` is not completely regular. -/
theorem seqCompactTychonoffCorkscrew_not_completelyRegular :
    ¬ CompletelyRegularSpace SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.not_completelyRegularSpace

/-! ### 4. σ-product of Cantor cube 2^(Set ℝ) (TBE-OP-4852, TBE-OP-4859, TBE-OP-4860) -/

/-- The σ-product of the Cantor cube indexed by `Set ℝ`. -/
abbrev SigmaProductCantorCubePowersetReals : Type :=
  SigmaProductCantorCube.SigmaProduct (Set ℝ)

/-- `SigmaProductCantorCubePowersetReals` satisfies the countable chain condition. -/
theorem sigmaProductCantorCube_ccc :
    ∀ S : Set (Set SigmaProductCantorCubePowersetReals),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  SigmaProductCantorCube.ccc

/-- `SigmaProductCantorCubePowersetReals` has cardinality strictly greater than `𝔠`. -/
theorem sigmaProductCantorCube_not_cardLeC :
    ¬ (#SigmaProductCantorCubePowersetReals ≤ 𝔠) :=
  SigmaProductCantorCube.not_cardinalityAtMostContinuum

/-- `SigmaProductCantorCubePowersetReals` has weight strictly greater than `𝔠`. -/
theorem sigmaProductCantorCube_not_weightLeC :
    ¬ WeightAtMostContinuum SigmaProductCantorCubePowersetReals :=
  SigmaProductCantorCube.not_weightAtMostContinuum

/-! ### 5. Lexicographic ω₁ × ℤ with top point (TBE-OP-4855) -/

/-- The lexicographic order `ω₁ × ℤ` with a top point adjoined, in its order topology. -/
abbrev LexOmegaOneIntTop : Type := TbeOp4855.Space

/-- `LexOmegaOneIntTop` is linearly orderable. -/
theorem lexOmegaOneIntTop_linearlyOrderable :
    ∃ o : LinearOrder LexOmegaOneIntTop, @OrderTopology LexOmegaOneIntTop _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- `LexOmegaOneIntTop` is hereditarily paracompact. -/
theorem lexOmegaOneIntTop_hereditarilyParacompact :
    HereditarilyParacompactSpace LexOmegaOneIntTop :=
  TbeOp4855.hereditarilyParacompactSpace

/-- `LexOmegaOneIntTop` is not first countable. -/
theorem lexOmegaOneIntTop_not_firstCountable : ¬ FirstCountableTopology LexOmegaOneIntTop :=
  TbeOp4855.not_firstCountableTopology

/-! ### 6. Kulesza's space (TBE-OP-4856) -/

/-- Kulesza's metrizable zero-dimensional space with `Ind > 0`. -/
abbrev KuleszaSpace : Type := Kulesza.KuleszaSpace

/-- Kulesza's space is metrizable. -/
theorem kuleszaSpace_metrizable : MetrizableSpace KuleszaSpace := Kulesza.metrizableSpace

/-- Kulesza's space is zero-dimensional. -/
theorem kuleszaSpace_zeroDimensional : ZeroDimensionalSpace KuleszaSpace :=
  Kulesza.zeroDimensionalSpace

/-- Kulesza's space is not linearly orderable. -/
theorem kuleszaSpace_not_linearlyOrderable :
    ¬ ∃ o : LinearOrder KuleszaSpace, @OrderTopology KuleszaSpace _ o.toPreorder := by
  rintro ⟨o, ho⟩
  exact Kulesza.not_clopenSeparated
    (@Kulesza.clopenSeparated_of_orderTopology KuleszaSpace _ o ho Kulesza.zeroDimensionalSpace)

/-- Kulesza's space is not weakly locally compact: every basic neighbourhood of the constant-`⊥`
sequence leaves cofinitely many coordinates free to take all successor ordinals in `ω₁`, which is
unbounded and hence cannot lie inside a compact subset. -/
theorem kuleszaSpace_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace KuleszaSpace := by
  intro hwlc
  let z0 : KuleszaSpace := ⟨fun _ ↦ ⊥, by
    refine ⟨Order.not_isSuccLimit_bot, fun k hk ↦ (Order.not_isSuccLimit_bot hk).elim⟩⟩
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds z0
  obtain ⟨V, hVK, hVo, hz0V⟩ := mem_nhds_iff.mp hKmem
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.mp hWo z0.val hz0V
  let m : ℕ := I.sup id + 1
  have hm_notMem : m ∉ I :=
    fun hm ↦ Nat.not_lt_of_ge (Finset.le_sup (f := id) hm) (Nat.lt_succ_self _)
  have himg : IsCompact ((fun w : KuleszaSpace ↦ w.val m) '' K) :=
    hKc.image (Kulesza.continuous_coord m)
  obtain ⟨s, hs⟩ := himg.elim_finite_subcover (fun γ : OmegaOne ↦ Set.Iio γ)
    (fun _ ↦ isOpen_Iio) (fun α _ ↦ mem_iUnion.mpr ⟨Order.succ α, Order.lt_succ α⟩)
  let bound : OmegaOne := s.sup id
  let a : ℕ → OmegaOne := fun i ↦ if i = m then Order.succ bound else ⊥
  have ha_mem : a ∈ Kulesza.kSet := by
    refine ⟨by simp [a, m],
      fun k hk ↦ by
        dsimp [a] at hk
        split_ifs at hk
        · exact (Order.not_isSuccLimit_succ _ hk).elim
        · exact (Order.not_isSuccLimit_bot hk).elim⟩
  have haW : a ∈ W := huW fun i hi ↦ by
    have hne : i ≠ m := fun heq ↦ hm_notMem (heq ▸ hi)
    simpa [a, hne] using (hu i hi).2
  have hbound_mem : Order.succ bound ∈ (fun w : KuleszaSpace ↦ w.val m) '' K :=
    ⟨⟨a, ha_mem⟩, hVK haW, by simp [a]⟩
  obtain ⟨γ, hγs, hlt⟩ := mem_iUnion₂.mp (hs hbound_mem)
  exact not_lt_of_ge (le_trans (Finset.le_sup (f := id) hγs) (Order.le_succ bound)) hlt

/-! ### 7. Deleted rational Bernstein–Niemytzki corkscrew (TBE-OP-4861, TBE-OP-4868) -/

/-- The deleted rational Bernstein–Niemytzki corkscrew. -/
abbrev DeletedRatNiemytzkiCorkscrew : Type :=
  TopologyByExample.S2MillerRefinements.DeletedRatNiemytzkiCorkscrew

/-- `DeletedRatNiemytzkiCorkscrew` is not completely regular. -/
theorem deletedRatNiemytzkiCorkscrew_not_completelyRegular :
    ¬ CompletelyRegularSpace DeletedRatNiemytzkiCorkscrew :=
  TopologyByExample.S2MillerRefinements.DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace

/-- `DeletedRatNiemytzkiCorkscrew` is first countable. -/
theorem deletedRatNiemytzkiCorkscrew_firstCountable :
    FirstCountableTopology DeletedRatNiemytzkiCorkscrew :=
  inferInstance

/-! ### 8. Sequentially compact non-Urysohn Hausdorff space (TBE-OP-4873, TBE-OP-4874) -/

/-- `ω₁ × (ℕ ∪ {∞})` with two poles adjoined. -/
abbrev SeqCompactNonUrysohnHausdorff : Type := T2NotUrysohnSeqCompact.Pt

/-- `SeqCompactNonUrysohnHausdorff` is not Urysohn. -/
theorem seqCompactNonUrysohnHausdorff_not_urysohn :
    ¬ T25Space SeqCompactNonUrysohnHausdorff :=
  T2NotUrysohnSeqCompact.not_t25Space

/-- `SeqCompactNonUrysohnHausdorff` is a Baire space. -/
theorem seqCompactNonUrysohnHausdorff_baire :
    BaireSpace SeqCompactNonUrysohnHausdorff :=
  T2NotUrysohnSeqCompact.baireSpace

/-- `SeqCompactTychonoffCorkscrew` is not first countable. -/
theorem seqCompactTychonoffCorkscrew_not_firstCountable :
    ¬ FirstCountableTopology SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.not_firstCountableTopology

/-! ### 9. KC property of Van Douwen's space (TBE-OP-4893) -/

/-- Van Douwen's space is a KC-space (every compact subset is closed). -/
theorem vanDouwen_kcSpace :
    KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  CoSober.VanDouwen.kcSpace TopologyByExample.MADSlicing.labelledFamily

/-! ### 10. Uncountable Johnstone dcpo (TBE-OP-0427, TBE-OP-4897) -/

/-- The `ω₁`-variant of Johnstone's dcpo with its Scott topology. -/
structure UncountableJohnstoneDcpo : Type where
  /-- The underlying point of `TbeOp0427.UncountableJohnstone`. -/
  val : TbeOp0427.UncountableJohnstone

namespace UncountableJohnstoneDcpo

instance : TopologicalSpace UncountableJohnstoneDcpo :=
  TopologicalSpace.induced UncountableJohnstoneDcpo.val
    TbeOp0427.UncountableJohnstone.scottTopology

attribute [local instance] TbeOp0427.UncountableJohnstone.scottTopology

/-- Canonical homeomorphism with `TbeOp0427.UncountableJohnstone`. -/
def homeomorphVal : UncountableJohnstoneDcpo ≃ₜ TbeOp0427.UncountableJohnstone where
  toFun := UncountableJohnstoneDcpo.val
  invFun := UncountableJohnstoneDcpo.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- `UncountableJohnstoneDcpo` is a Scott space. -/
theorem scottTopologySpace : ScottTopologySpace UncountableJohnstoneDcpo := by
  have h : ScottTopologySpace TbeOp0427.UncountableJohnstone :=
    ScottBridge.scottTopologySpace TbeOp0427.UncountableJohnstone.isScottTopology_scottTopology
  exact (Homeomorph.scottTopologySpace_iff homeomorphVal).2 h

/-- `UncountableJohnstoneDcpo` is `T₀`. -/
theorem t0Space : T0Space UncountableJohnstoneDcpo := by
  have : T0Space TbeOp0427.UncountableJohnstone :=
    ScottBridge.t0Space TbeOp0427.UncountableJohnstone.isScottTopology_scottTopology
  exact homeomorphVal.isEmbedding.t0Space

/-- `UncountableJohnstoneDcpo` is well-filtered. -/
theorem wellFilteredSpace : WellFilteredSpace UncountableJohnstoneDcpo := by
  have h : WellFilteredSpace TbeOp0427.UncountableJohnstone :=
    TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace.1
      TbeOp0427.UncountableJohnstone.isWellFilteredSpace
  exact (Homeomorph.wellFilteredSpace_iff homeomorphVal).2 h

/-- `UncountableJohnstoneDcpo` is not sober. -/
theorem not_soberSpace : ¬ SoberSpace UncountableJohnstoneDcpo := fun h ↦
  TbeOp0427.UncountableJohnstone.not_isSoberSpace
    (ScottBool.isSoberSpace_iff_soberSpace.2 ((Homeomorph.soberSpace_iff homeomorphVal).1 h))

/-- `UncountableJohnstoneDcpo` is uncountable. -/
theorem not_countable : ¬ Countable UncountableJohnstoneDcpo := fun h ↦ by
  let _ : Countable UncountableJohnstoneDcpo := h
  exact TbeOp0427.UncountableJohnstone.not_countable homeomorphVal.symm.injective.countable

/-- `UncountableJohnstoneDcpo` is not compact. -/
theorem not_compactSpace : ¬ CompactSpace UncountableJohnstoneDcpo := fun h ↦ by
  let _ : CompactSpace UncountableJohnstoneDcpo := h
  apply TbeOp0427.UncountableJohnstone.not_compactSpace
  rw [← isCompact_univ_iff, ← homeomorphVal.range_coe]
  exact isCompact_range homeomorphVal.continuous

/-- `UncountableJohnstoneDcpo` is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace UncountableJohnstoneDcpo := fun h ↦
  TbeOp0427.UncountableJohnstone.not_coherentSpace
    ((Homeomorph.coherentSpace_iff homeomorphVal).1 h)

/-- `UncountableJohnstoneDcpo` is a Baire space. -/
theorem baireSpace : BaireSpace UncountableJohnstoneDcpo :=
  have := TbeOp0427.UncountableJohnstone.baireSpace
  homeomorphVal.isOpenEmbedding.baireSpace

instance : Nonempty UncountableJohnstoneDcpo :=
  ⟨⟨.top ⊥⟩⟩

end UncountableJohnstoneDcpo

/-! ### 11. Complete ℚ-branching metric tree (TBE-OP-4904, TBE-OP-4906) -/

/-- The complete metric tree with countable branching at every rational interior point. -/
abbrev CompleteQBranchingTree : Type := BranchingTree.Space

/-- `CompleteQBranchingTree` has the fixed-point property. -/
theorem completeQBranchingTree_fpp : FixedPointProperty CompleteQBranchingTree :=
  BranchingTree.fixedPointProperty

/-- `CompleteQBranchingTree` is nowhere locally compact. -/
theorem completeQBranchingTree_nowhereLocallyCompact :
    NowhereLocallyCompactSpace CompleteQBranchingTree :=
  BranchingTree.nowhereLocallyCompact

/-- `CompleteQBranchingTree` is not σ-compact. -/
theorem completeQBranchingTree_not_sigmaCompact : ¬ SigmaCompactSpace CompleteQBranchingTree :=
  BranchingTree.not_sigmaCompact

/-! ### 12. Compact T₁ homogeneous non-bihomogeneous space on ℤ (TBE-OP-4927) -/

/-- Compact `T₁` homogeneous non-bihomogeneous space on `ℤ`. -/
abbrev CompactT1HomogeneousNonBihomogeneousInt : Type := TbeOp4927.Space

/-- `CompactT1HomogeneousNonBihomogeneousInt` is not bihomogeneous. -/
theorem compactT1HomogeneousNonBihomogeneousInt_not_bihomogeneous :
    ¬ BihomogeneousSpace CompactT1HomogeneousNonBihomogeneousInt :=
  TbeOp4927.not_bihomogeneous

/-! ### 13. van Mill–Pol Baire space with non-Baire countable power (TBE-OP-4934, TBE-OP-4937) -/

/-- The chosen stationary subset `B ⊆ ω₁` from the Ulam partition used in the van Mill–Pol
Baire space. -/
def vanMillPolStationary : Set OmegaOne :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose

theorem vanMillPolStationary_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationary :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec.choose_spec.1

theorem vanMillPolStationary_compl_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationaryᶜ := by
  obtain ⟨A, -, hA, hdisj, -⟩ := FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec
  exact fun C hC ↦
    (hA 0 C hC).mono (inter_subset_inter_right _ fun _ hx ↦ disjoint_left.1 (hdisj 0).symm hx)

/-- The van Mill–Pol Baire space `SupSpace B ⊕ SupSpace Bᶜ` whose countable power is not Baire. -/
abbrev VanMillPolBaireSpace : Type :=
  StationaryBaire.SupSpace vanMillPolStationary ⊕ StationaryBaire.SupSpace vanMillPolStationaryᶜ

/-- `VanMillPolBaireSpace` is a Baire space. -/
theorem vanMillPolBaireSpace_baire : BaireSpace VanMillPolBaireSpace :=
  baireSpace_sum_iff.2
    ⟨StationaryBaire.baireSpace_supSpace vanMillPolStationary_isStationary,
     StationaryBaire.baireSpace_supSpace vanMillPolStationary_compl_isStationary⟩

/-- The countable power of `VanMillPolBaireSpace` is not a Baire space. -/
theorem vanMillPolBaireSpace_countablePower_not_baire :
    ¬ BaireSpace (ℕ → VanMillPolBaireSpace) :=
  StationaryBaire.not_baireSpace_pi_sum
    (StationaryBaire.unbounded_of_isStationary vanMillPolStationary_isStationary)
    (StationaryBaire.unbounded_of_isStationary vanMillPolStationary_compl_isStationary)
    disjoint_compl_right

end TopologyByExample.OpenProblemFrontierSpaces
