/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch8ChSequentialS
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
public import TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompleteMetricBiconnectedProfile
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# Cardinality closures for base spaces

This file provides Lean proofs closing the remaining main-property cardinality cells
(`cardinality-c`, `cardinality-less-than-c`, and `cardinality-at-most-2-to-c`) for
base spaces whose only remaining unknown main properties are cardinality properties.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function TopologicalSpace Filter Topology
open scoped Cardinal

namespace TopologyByExample.CardinalityOnlyMainClosures

/-! ## General helper lemmas -/

/-- Under CH, every uncountable type of cardinality at most `𝔠` has cardinality `𝔠`. -/
theorem mk_eq_continuum_of_ch_of_not_countable_of_le {X : Type}
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (hnc : ¬ Countable X) (hle : #X ≤ 𝔠) : #X = 𝔠 := by
  have hgt : ℵ₀ < #X := by
    by_contra h
    exact hnc (Cardinal.mk_le_aleph0_iff.1 (not_lt.1 h))
  have hge : ℵ₁ ≤ #X := Cardinal.aleph_one_le_iff.2 hgt
  exact le_antisymm hle (hCH ▸ hge)

/-- If `#X = ℵ₁` and CH fails, then `#X < 𝔠`. -/
theorem mk_lt_continuum_of_eq_aleph_one_of_not_ch {X : Type}
    (hcard : #X = ℵ₁) (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : #X < 𝔠 := by
  rw [hcard]
  exact lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm

/-- Every nontrivial connected compact Hausdorff space has cardinality at least `𝔠`. -/
theorem continuum_le_mk_of_connected_compact_t2 {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X] : 𝔠 ≤ #X := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨f, hf0, hf1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) (isClosed_singleton (x := b))
    (Set.disjoint_singleton.2 hab)
  have hsub : Icc (0 : ℝ) 1 ⊆ range f := by
    have hconn : IsPreconnected (range f) := by
      rw [← image_univ]
      exact isPreconnected_univ.image f f.continuous.continuousOn
    have h0 : (0 : ℝ) ∈ range f := ⟨a, hf0 (mem_singleton a)⟩
    have h1 : (1 : ℝ) ∈ range f := ⟨b, hf1 (mem_singleton b)⟩
    exact hconn.Icc_subset h0 h1
  calc
    𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
    _ ≤ #(range f) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #X := Cardinal.mk_range_le

/-- The compact Suslin interval `SuslinCantorCone.Height L` has cardinality at least `𝔠`. -/
theorem continuum_le_mk_suslinBase (L : SuslinLine.StandardLine) :
    𝔠 ≤ #(SuslinDoubleArrow.Base L) := by
  have : CompactSpace (SuslinDoubleArrow.Base L) := inferInstance
  have : T2Space (SuslinDoubleArrow.Base L) := inferInstance
  have : ConnectedSpace (SuslinDoubleArrow.Base L) := inferInstance
  have : Nontrivial (SuslinDoubleArrow.Base L) :=
    ⟨⟨⊥, ⊤, ne_of_lt (SuslinDoubleArrow.bot_lt_top_base L)⟩⟩
  exact continuum_le_mk_of_connected_compact_t2

/-- In a compact Hausdorff space with no nontrivial convergent sequence, every infinite closed
subset contains two disjoint infinite closed subsets. -/
private theorem exists_disjoint_infinite_isClosed_subsets {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hno : ¬ HasNontrivialConvergentSequence X)
    {F : Set X} (hFc : IsClosed F) (hFinf : F.Infinite) :
    ∃ F₀ F₁ : Set X, IsClosed F₀ ∧ IsClosed F₁ ∧ F₀ ⊆ F ∧ F₁ ⊆ F ∧
      Disjoint F₀ F₁ ∧ F₀.Infinite ∧ F₁.Infinite := by
  classical
  have exists_acc_of_inf : ∀ {S : Set X}, IsClosed S → S.Infinite →
      ∃ x ∈ S, ∀ U, IsOpen U → x ∈ U → (S ∩ U).Infinite := by
    intro S hSc hSinf
    by_contra hnone
    push Not at hnone
    have hcov : S ⊆ ⋃ x : S, (Classical.choose (hnone x.val x.property)) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, (Classical.choose_spec (hnone x hx)).2.1⟩
    obtain ⟨t, ht⟩ := hSc.isCompact.elim_finite_subcover
      (fun x : S ↦ Classical.choose (hnone x.val x.property))
      (fun x ↦ (Classical.choose_spec (hnone x.val x.property)).1) hcov
    have hfin : S.Finite := by
      refine (t.finite_toSet.biUnion fun x _ ↦
        (Classical.choose_spec (hnone x.val x.property)).2.2).subset ?_
      intro y hy
      obtain ⟨x, hxt, hyU⟩ := mem_iUnion₂.1 (ht hy)
      exact mem_iUnion₂.2 ⟨x, hxt, hy, hyU⟩
    exact hSinf hfin
  obtain ⟨x₀, hx₀F, hx₀⟩ := exists_acc_of_inf hFc hFinf
  have hex2 : ∃ x₁ ∈ F, x₁ ≠ x₀ ∧ ∀ U, IsOpen U → x₁ ∈ U → (F ∩ U).Infinite := by
    by_contra huniq
    push Not at huniq
    have hinf_diff : (F \ {x₀}).Infinite := hFinf.sdiff (finite_singleton x₀)
    have : Infinite ↥(F \ {x₀}) := hinf_diff.to_subtype
    let seq : ℕ ↪ ↥(F \ {x₀}) := Infinite.natEmbedding ↥(F \ {x₀})
    apply hno
    refine ⟨fun n ↦ (seq n).val, x₀, fun m n h ↦ seq.injective (Subtype.ext h), ?_⟩
    rw [tendsto_nhds]
    intro U hUo hx₀U
    have hrest_closed : IsClosed (F \ U) := hFc.sdiff hUo
    have hrest_fin : (F \ U).Finite := by
      by_contra hrest_inf
      obtain ⟨x₁, hx₁, hx₁acc⟩ := exists_acc_of_inf hrest_closed hrest_inf
      have hx₁ne : x₁ ≠ x₀ := fun h ↦ hx₁.2 (h ▸ hx₀U)
      obtain ⟨V, hVo, hx₁V, hVfin⟩ := huniq x₁ hx₁.1 hx₁ne
      exact hx₁acc V hVo hx₁V (hVfin.subset fun z ⟨hz1, hz2⟩ ↦ ⟨hz1.1, hz2⟩)
    have hbad : {n : ℕ | (seq n).val ∉ U}.Finite :=
      (hrest_fin.preimage (fun m _ n _ hmn ↦ seq.injective (Subtype.ext hmn))).subset
        fun n hn ↦ ⟨(seq n).property.1, hn⟩
    obtain ⟨N, hN⟩ := hbad.bddAbove
    exact Filter.eventually_atTop.2 ⟨N + 1, fun n hn ↦ by
      by_contra hnu
      exact absurd (hN hnu) (by omega)⟩
  obtain ⟨x₁, hx₁F, hx₁ne, hx₁⟩ := hex2
  obtain ⟨U₀, U₁, hU₀o, hU₁o, hx₀U₀, hx₁U₁, hdisjU⟩ := t2_separation hx₁ne.symm
  obtain ⟨K₀, hK₀nhds, hK₀c, hK₀U₀⟩ := exists_mem_nhds_isClosed_subset (hU₀o.mem_nhds hx₀U₀)
  obtain ⟨K₁, hK₁nhds, hK₁c, hK₁U₁⟩ := exists_mem_nhds_isClosed_subset (hU₁o.mem_nhds hx₁U₁)
  obtain ⟨V₀, hV₀K₀, hV₀o, hx₀V₀⟩ := mem_nhds_iff.1 hK₀nhds
  obtain ⟨V₁, hV₁K₁, hV₁o, hx₁V₁⟩ := mem_nhds_iff.1 hK₁nhds
  refine ⟨F ∩ K₀, F ∩ K₁, hFc.inter hK₀c, hFc.inter hK₁c, inter_subset_left, inter_subset_left,
    hdisjU.mono (inter_subset_right.trans hK₀U₀) (inter_subset_right.trans hK₁U₁),
    (hx₀ V₀ hV₀o hx₀V₀).mono (inter_subset_inter_right F hV₀K₀),
    (hx₁ V₁ hV₁o hx₁V₁).mono (inter_subset_inter_right F hV₁K₁)⟩

/-- Every infinite compact Hausdorff space with no nontrivial convergent sequence has cardinality
at least `𝔠`. -/
theorem continuum_le_mk_of_compact_t2_no_conv_seq {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Infinite X] (hno : ¬ HasNontrivialConvergentSequence X) :
    𝔠 ≤ #X := by
  classical
  let Good := {F : Set X // IsClosed F ∧ F.Infinite}
  let splitLeft : Good → Good := fun F ↦
    let h := exists_disjoint_infinite_isClosed_subsets hno F.property.1 F.property.2
    ⟨h.choose, h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.2.2.2.2.1⟩
  let splitRight : Good → Good := fun F ↦
    let h := exists_disjoint_infinite_isClosed_subsets hno F.property.1 F.property.2
    ⟨h.choose_spec.choose, h.choose_spec.choose_spec.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2⟩
  have hL_sub : ∀ F : Good, (splitLeft F).val ⊆ F.val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.1
  have hR_sub : ∀ F : Good, (splitRight F).val ⊆ F.val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.2.1
  have hLR_disj : ∀ F : Good, Disjoint (splitLeft F).val (splitRight F).val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.2.2.1
  let root : Good := ⟨Set.univ, isClosed_univ, infinite_univ⟩
  let tree : (ℕ → Bool) → ℕ → Good := fun b ↦
    Nat.rec root fun n cur ↦ if b n then splitRight cur else splitLeft cur
  have htree_anti : ∀ b : ℕ → Bool, Antitone fun n ↦ (tree b n).val := by
    intro b
    refine antitone_nat_of_succ_le fun n ↦ ?_
    change (if b n then splitRight (tree b n) else splitLeft (tree b n)).val ⊆ (tree b n).val
    split_ifs
    · exact hR_sub _
    · exact hL_sub _
  have hne : ∀ b : ℕ → Bool, (⋂ n, (tree b n).val).Nonempty := fun b ↦
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (tree b n).val)
      (fun n ↦ htree_anti b (Nat.le_succ n))
      (fun n ↦ (tree b n).property.2.nonempty)
      (tree b 0).property.1.isCompact
      (fun n ↦ (tree b n).property.1)
  choose Φ hΦ using hne
  have hΦ_inj : Injective Φ := by
    intro b₁ b₂ hEq
    by_contra hne_b
    have hex : ∃ n, b₁ n ≠ b₂ n := by
      by_contra hall; push Not at hall; exact hne_b (funext hall)
    let n := Nat.find hex
    have hn_ne : b₁ n ≠ b₂ n := Nat.find_spec hex
    have hprefix : ∀ k ≤ n, tree b₁ k = tree b₂ k := by
      intro k hk
      induction k with
      | zero => rfl
      | succ m ih =>
        have hm : m < n := Nat.lt_of_succ_le hk
        have hbm : b₁ m = b₂ m := not_not.1 (Nat.find_min hex hm)
        change (if b₁ m then splitRight (tree b₁ m) else splitLeft (tree b₁ m)) =
          (if b₂ m then splitRight (tree b₂ m) else splitLeft (tree b₂ m))
        rw [hbm, ih (le_of_lt hm)]
    have hsame : tree b₁ n = tree b₂ n := hprefix n le_rfl
    have h1 : Φ b₁ ∈ (tree b₁ (n + 1)).val := mem_iInter.1 (hΦ b₁) (n + 1)
    have h2 : Φ b₁ ∈ (tree b₂ (n + 1)).val := hEq ▸ mem_iInter.1 (hΦ b₂) (n + 1)
    change Φ b₁ ∈ (if b₁ n then splitRight (tree b₁ n) else splitLeft (tree b₁ n)).val at h1
    change Φ b₁ ∈ (if b₂ n then splitRight (tree b₂ n) else splitLeft (tree b₂ n)).val at h2
    rw [← hsame] at h2
    cases hb1 : b₁ n <;> cases hb2 : b₂ n
    · exact hn_ne (hb1.trans hb2.symm)
    · simp only [hb1, Bool.false_eq_true, ite_false] at h1
      simp only [hb2, ite_true] at h2
      exact disjoint_left.1 (hLR_disj (tree b₁ n)) h1 h2
    · simp only [hb1, ite_true] at h1
      simp only [hb2, Bool.false_eq_true, ite_false] at h2
      exact disjoint_left.1 (hLR_disj (tree b₁ n)) h2 h1
    · exact hn_ne (hb1.trans hb2.symm)
  have hcantor : #(ℕ → Bool) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.two_power_aleph0]
  exact hcantor ▸ Cardinal.mk_le_of_injective hΦ_inj

/-! ## 1. `cantor-cube-omega-one` -/

/-- `{0, 1}^{ω₁}` does not have cardinality strictly less than `𝔠`. -/
theorem cantorCubeOmegaOne_not_cardinalityLessThanContinuum :
    ¬ #(CantorCubeOmegaOne.Space) < 𝔠 := by
  have hge : 𝔠 ≤ #(CantorCubeOmegaOne.Space) := by
    change 𝔠 ≤ #(OmegaOne → Bool)
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
      OrdinalCardinalities.omegaOne, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) (le_of_lt Cardinal.aleph0_lt_aleph_one)
  exact not_lt_of_ge hge

/-- Under `2^{ℵ₁} = 𝔠`, `{0, 1}^{ω₁}` has cardinality `𝔠`. -/
theorem cantorCubeOmegaOne_cardinalityContinuum_of_two_pow_aleph_one
    (h : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(CantorCubeOmegaOne.Space) = 𝔠 := by
  change #(OmegaOne → Bool) = 𝔠
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  exact h

/-- Under `2^{ℵ₁} ≠ 𝔠`, `{0, 1}^{ω₁}` does not have cardinality `𝔠`. -/
theorem cantorCubeOmegaOne_not_cardinalityContinuum_of_two_pow_aleph_one_ne
    (h : ¬ ((2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    ¬ (#(CantorCubeOmegaOne.Space) = 𝔠) := by
  change ¬ (#(OmegaOne → Bool) = 𝔠)
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  exact h

/-! ## 2. `cantor-cube-two-to-c` -/

/-- `{0, 1}^{2^𝔠}` has cardinality strictly greater than `2^𝔠`. -/
theorem cantorCubeTwoToC_not_cardinalityAtMostTwoToC :
    ¬ (#(CantorCubeTwoToC.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Set ℝ → Bool) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_set, Cardinal.mk_real,
    Cardinal.lift_id, Cardinal.lift_id]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 3. `ch-compact-s-space` -/

/-- Under CH, the compact S-space has cardinality `𝔠`. -/
theorem chCompactSSpace_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(CHCompactSSpace.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(CHCompactSSpace.Space hCH) := by
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective (CHCompactSSpace.inrPt_injective (hCH := hCH))
  exact le_antisymm (CHCompactSSpace.cardinalityAtMostContinuum (hCH := hCH)) hge

/-! ## 4. `ch-sequential-scattered-s` -/

/-- Under CH, the sequential scattered S-space has cardinality `𝔠`. -/
theorem chSequentialScatteredS_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(ChSequentialScatteredS.Space hCH) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le hCH
    (ChSequentialScatteredS.not_countable hCH)
    (ChSequentialScatteredS.cardinalityAtMostContinuum hCH)

/-! ## 5. `closed-ordinal-c-plus` -/

/-- `[0, 𝔠⁺]` has cardinality at most `2^𝔠`. -/
theorem closedOrdinalCPlus_cardinalityAtMostTwoToC :
    #(ClosedOrdinalCPlus.Space) ≤ 2 ^ 𝔠 := by
  change #(WithTop ClosedOrdinalCPlus.CPlus) ≤ 2 ^ 𝔠
  have hcp : #ClosedOrdinalCPlus.CPlus ≤ 2 ^ 𝔠 := by
    have hinj : Injective (Subtype.val : ClosedOrdinalCPlus.CPlus → Set ℝ) := Subtype.val_injective
    calc
      #ClosedOrdinalCPlus.CPlus ≤ #(Set ℝ) := Cardinal.mk_le_of_injective hinj
      _ = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_real]
  have h2inf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    le_of_lt (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor 𝔠))
  have e : WithTop ClosedOrdinalCPlus.CPlus ≃ Option ClosedOrdinalCPlus.CPlus := Equiv.refl _
  rw [Cardinal.mk_congr e, Cardinal.mk_option]
  exact Cardinal.add_le_of_le h2inf hcp (le_trans (by norm_num : (1 : Cardinal.{0}) ≤ ℵ₀) h2inf)

/-! ## 6. `complete-metric-biconnected-space` -/

/-- Under CH, the complete metric biconnected space has cardinality `𝔠`. -/
theorem completeMetricBiconnected_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(CompleteMetricBiconnected.Space hCH) = 𝔠 := by
  have hle : #(CompleteMetricBiconnected.Space hCH) ≤ 𝔠 := by
    have hcarrier : #MillerPlane.carrier ≤ 𝔠 := by
      calc
        #MillerPlane.carrier ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = 𝔠 := by
          rw [Cardinal.mk_prod, Cardinal.mk_real]
          simp only [Cardinal.lift_id]
          exact Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    have hidx : #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData) ≤ 𝔠 := by
      obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense Conj5ThinSeed.Horizontal
      let Φ : Conj5Complete.Index hCH Conj5ThinSeed.actualStripData → (D → MillerPlane.carrier) :=
        fun P x ↦ (P.homeomorph x.val).val
      have hΦ : Injective Φ := by
        intro P Q hPQ
        have hcontP : Continuous (fun x : Conj5ThinSeed.Horizontal ↦ (P.homeomorph x).val) :=
          continuous_subtypeVal.comp P.homeomorph.continuous
        have hcontQ : Continuous (fun x : Conj5ThinSeed.Horizontal ↦ (Q.homeomorph x).val) :=
          continuous_subtypeVal.comp Q.homeomorph.continuous
        have heq_fun : (fun x ↦ (P.homeomorph x).val) = (fun x ↦ (Q.homeomorph x).val) :=
          Continuous.ext_on hDd hcontP hcontQ fun x hx ↦ congrFun hPQ ⟨x, hx⟩
        have hpts : P.piece.points = Q.piece.points := by
          ext y
          constructor
          · intro hy
            obtain ⟨x, hx⟩ := P.homeomorph.surjective ⟨y, hy⟩
            have h1 : (P.homeomorph x).val = y := congrArg Subtype.val hx
            rw [← h1, congrFun heq_fun x]
            exact (Q.homeomorph x).property
          · intro hy
            obtain ⟨x, hx⟩ := Q.homeomorph.surjective ⟨y, hy⟩
            have h1 : (Q.homeomorph x).val = y := congrArg Subtype.val hx
            rw [← h1, ← congrFun heq_fun x]
            exact (P.homeomorph x).property
        rcases P with ⟨⟨p1, p2, p3, p4, p5⟩, psub, phom, pcore⟩
        rcases Q with ⟨⟨q1, q2, q3, q4, q5⟩, qsub, qhom, qcore⟩
        dsimp only at hpts heq_fun
        subst hpts
        have hhom : phom = qhom := Homeomorph.ext fun x ↦ Subtype.ext (congrFun heq_fun x)
        subst hhom
        rfl
      have hD : #D ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hDc
      calc
        #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData)
            ≤ #(D → MillerPlane.carrier) := Cardinal.mk_le_of_injective hΦ
        _ = (#MillerPlane.carrier) ^ #D := by
          rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 ^ ℵ₀ :=
          (Cardinal.power_le_power_right hcarrier).trans
            (Cardinal.power_le_power_left Cardinal.continuum_ne_zero hD)
        _ = 𝔠 := Cardinal.continuum_power_aleph0
    have hcopies : #(Conj5Complete.Copies hCH) ≤ 𝔠 := by
      change #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData × ℝ) ≤ 𝔠
      rw [Cardinal.mk_prod, Cardinal.mk_real]
      simp only [Cardinal.lift_id]
      exact (mul_le_mul_left hidx 𝔠).trans
        (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le))
    have hpiece : ∀ i : Conj5Complete.Copies hCH, #(Conj5Complete.Piece hCH i) ≤ 𝔠 := by
      intro i
      change #(MetricAmalgam.Padding
        (Conj5CompletePieces.Normalized i.1) Conj5Carrier.core.points i.1.labels) ≤ 𝔠
      have hnorm : #(Conj5CompletePieces.Normalized i.1) ≤ 𝔠 := by
        have e := (Conj5CompletePieces.normalizedHomeomorph i.1).toEquiv
        rw [Cardinal.mk_congr e]
        exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans (by
          change #(Conj5ThinSeed.Horizontal × ℝ) ≤ 𝔠
          rw [Cardinal.mk_prod, Cardinal.mk_real]
          simp only [Cardinal.lift_id]
          have hH : #Conj5ThinSeed.Horizontal ≤ 𝔠 := by
            have : Countable (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) :=
              inferInstance
            have hsc : #(TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) ≤ ℵ₀ :=
              Cardinal.mk_le_aleph0
            let ψ : Conj5ThinSeed.Horizontal →
                Set (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) :=
              fun x ↦ {U | x ∈ U.val}
            have hψ : Injective ψ := by
              intro x y hxy
              refine Inseparable.eq (inseparable_iff_forall_isOpen.2 fun U hUo ↦ ?_)
              constructor
              · intro hx
                obtain ⟨V, hVB, hxV, hVU⟩ :=
                  (TopologicalSpace.isBasis_countableBasis _).isOpen_iff.1 hUo x hx
                exact hVU (show (⟨V, hVB⟩ : _) ∈ ψ y from hxy ▸ hxV)
              · intro hy
                obtain ⟨V, hVB, hyV, hVU⟩ :=
                  (TopologicalSpace.isBasis_countableBasis _).isOpen_iff.1 hUo y hy
                exact hVU (show (⟨V, hVB⟩ : _) ∈ ψ x from hxy.symm ▸ hyV)
            calc
              #Conj5ThinSeed.Horizontal
                  ≤ #(Set (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal)) :=
                Cardinal.mk_le_of_injective hψ
              _ = 2 ^ #(TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) := Cardinal.mk_set
              _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num) hsc
              _ = 𝔠 := Cardinal.two_power_aleph0
          exact (mul_le_mul_left hH 𝔠).trans
            (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)))
      have hcore : #(MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ)) ≤ 𝔠 := by
        have : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
        have : Countable (MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ)) :=
          Countable.of_equiv ↥(i.1.labelsᶜ) MetricAmalgam.DiscreteCore.equiv.symm
        exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le
      have esum : MetricAmalgam.Padding
          (Conj5CompletePieces.Normalized i.1) Conj5Carrier.core.points i.1.labels ≃
          Conj5CompletePieces.Normalized i.1 ⊕
            MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ) :=
        { toFun := fun x ↦ x.val
          invFun := fun x ↦ ⟨x⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
      rw [Cardinal.mk_congr esum, Cardinal.mk_sum]
      simp only [Cardinal.lift_id]
      exact Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hnorm hcore
    have hsurj : Surjective (fun p : Σ i : Conj5Complete.Copies hCH, Conj5Complete.Piece hCH i ↦
        MetricAmalgam.ofPiece (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) p.1 p.2) := by
      intro x
      obtain ⟨i, y, rfl⟩ := MetricAmalgam.exists_piece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) x
      exact ⟨⟨i, y⟩, rfl⟩
    calc
      #(CompleteMetricBiconnected.Space hCH)
          ≤ #(Σ i : Conj5Complete.Copies hCH, Conj5Complete.Piece hCH i) :=
        Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.sum (fun i ↦ #(Conj5Complete.Piece hCH i)) := Cardinal.mk_sigma _
      _ ≤ #(Conj5Complete.Copies hCH) * 𝔠 := by
        calc
          Cardinal.sum (fun i ↦ #(Conj5Complete.Piece hCH i))
              ≤ Cardinal.sum (fun _ : Conj5Complete.Copies hCH ↦ 𝔠) :=
            Cardinal.sum_le_sum _ _ hpiece
          _ = #(Conj5Complete.Copies hCH) * 𝔠 := by simp
      _ ≤ 𝔠 * 𝔠 := mul_le_mul_left hcopies 𝔠
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  have hnc : ¬ Countable (CompleteMetricBiconnected.Space hCH) := by
    intro hcnt
    have : SeparableSpace (CompleteMetricBiconnected.Space hCH) := inferInstance
    exact CompleteMetricBiconnected.not_separableSpace hCH this
  exact mk_eq_continuum_of_ch_of_not_countable_of_le hCH hnc hle

/-! ## 7. `first-countable-corson-non-eberlein` -/

/-- The first-countable Corson non-Eberlein compactum has cardinality `𝔠`. -/
theorem firstCountableCorsonNonEberlein_cardinalityContinuum :
    #(FirstCountableCorsonNonEberlein.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(FirstCountableCorsonNonEberlein.Space) := by
    let emb : (ℕ → Bool) → FirstCountableCorsonNonEberlein.Space := fun b ↦
      ⟨fun t ↦ decide (t.val.1 = ∅ ∧ ∀ i (hi : i < t.val.2.length), t.val.2[i] = b i), by
        refine ⟨?_, ?_, ?_, ?_⟩
        · intro s t hs ht
          simp only [decide_eq_true_eq] at hs ht
          rcases le_total s.val.2.length t.val.2.length with hlen | hlen
          · left
            refine Or.inl ⟨by rw [hs.1, ht.1], ?_⟩
            refine ⟨t.val.2.drop s.val.2.length, ?_⟩
            apply List.ext_getElem
            · simp [hlen]
            · intro i hi1 hi2
              by_cases hi : i < s.val.2.length
              · rw [List.getElem_append_left hi, hs.2 i hi, ht.2 i (lt_of_lt_of_le hi hlen)]
              · rw [List.getElem_append_right (not_lt.1 hi)]
                simp [Nat.add_sub_of_le (not_lt.1 hi)]
          · right
            refine Or.inl ⟨by rw [hs.1, ht.1], ?_⟩
            refine ⟨s.val.2.drop t.val.2.length, ?_⟩
            apply List.ext_getElem
            · simp [hlen]
            · intro i hi1 hi2
              by_cases hi : i < t.val.2.length
              · rw [List.getElem_append_left hi, ht.2 i hi, hs.2 i (lt_of_lt_of_le hi hlen)]
              · rw [List.getElem_append_right (not_lt.1 hi)]
                simp [Nat.add_sub_of_le (not_lt.1 hi)]
        · intro s t ht hst
          simp only [decide_eq_true_eq] at ht ⊢
          rcases hst with ⟨h1, r, hr⟩ | ⟨hsub, hne, _⟩
          · refine ⟨h1.trans ht.1, ?_⟩
            intro i hi
            have hi' : i < t.val.2.length := by rw [← hr, List.length_append]; omega
            have hget : s.val.2[i] = t.val.2[i] := by
              simp only [← hr, List.getElem_append_left hi]
            rw [hget]
            exact ht.2 i hi'
          · exfalso
            exact hne (Set.subset_empty_iff.1 (ht.1 ▸ hsub.1) |>.trans ht.1.symm)
        · simp [FirstCountableCorsonNonEberlein.root]
        · intro t ht
          simp only [decide_eq_true_eq] at ht
          cases hbn : b t.val.2.length
          · left
            dsimp only
            rw [decide_eq_true_eq]
            refine ⟨ht.1, fun i hi ↦ ?_⟩
            by_cases hlt : i < t.val.2.length
            · simp only [FirstCountableCorsonNonEberlein.leftChild]
              rw [List.getElem_append_left hlt]; exact ht.2 i hlt
            · have hi_eq : i = t.val.2.length := by
                simp only [FirstCountableCorsonNonEberlein.leftChild, List.length_append,
                  List.length_singleton] at hi
                omega
              subst hi_eq
              simp [FirstCountableCorsonNonEberlein.leftChild, hbn]
          · right
            dsimp only
            rw [decide_eq_true_eq]
            refine ⟨ht.1, fun i hi ↦ ?_⟩
            by_cases hlt : i < t.val.2.length
            · simp only [FirstCountableCorsonNonEberlein.rightChild]
              rw [List.getElem_append_left hlt]; exact ht.2 i hlt
            · have hi_eq : i = t.val.2.length := by
                simp only [FirstCountableCorsonNonEberlein.rightChild, List.length_append,
                  List.length_singleton] at hi
                omega
              subst hi_eq
              simp [FirstCountableCorsonNonEberlein.rightChild, hbn]⟩
    have hemb : Injective emb := by
      intro b₁ b₂ hEq
      funext n
      let w : List Bool := List.ofFn fun i : Fin (n + 1) ↦ b₁ i
      let t : FirstCountableCorsonNonEberlein.T := ⟨(∅, w), empty_subset _, isClosed_empty⟩
      have h1 : (emb b₁).val t = true := by
        simp only [emb, t, decide_eq_true_eq, true_and]
        intro i hi
        dsimp only [w]
        rw [List.getElem_ofFn]
      have h2 : (emb b₂).val t = true := by
        rw [← hEq]; exact h1
      simp only [emb, t, decide_eq_true_eq] at h2
      have hget := h2.2 n (by simp [w])
      dsimp only [w] at hget
      rw [List.getElem_ofFn] at hget
      exact hget
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective hemb
  exact le_antisymm FirstCountableCorsonNonEberlein.cardinalityAtMostContinuum hge

/-! ## 8. `fort-two-to-c` -/

/-- The Fort space on `2^𝔠` has cardinality at most `2^𝔠`. -/
theorem fortTwoToC_cardinalityAtMostTwoToC : #(FortTwoToC.Space) ≤ 2 ^ 𝔠 := by
  have e : FortTwoToC.Space ≃ Option (Set ℝ) :=
    Equiv.optionCongr (WithTopology.equiv (Set ℝ) ⊥)
  have h2inf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    le_of_lt (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor 𝔠))
  rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_set, Cardinal.mk_real,
    Cardinal.add_one_eq h2inf]

/-! ## 9. `franklin-compact` -/

/-- Franklin's compactum has cardinality `𝔠`. -/
theorem franklinCompact_cardinalityContinuum : #(FranklinCompact.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(FranklinCompact.Space) := by
    have hinj : Injective (fun a : FranklinCompact.madFamily ↦
        (OnePoint.some (FranklinCompact.Psi.mad a) : FranklinCompact.Space)) :=
      fun _ _ h ↦ FranklinCompact.Psi.mad.inj (OnePoint.coe_injective h)
    calc
      𝔠 = #FranklinCompact.madFamily := FranklinCompact.mk_madFamily.symm
      _ ≤ #(FranklinCompact.Space) := Cardinal.mk_le_of_injective hinj
  exact le_antisymm FranklinCompact.cardinalityAtMostContinuum hge

/-! ## 10. `gruenhage-nyikos-zd` -/

/-- Under `MA(σ-centred) + ¬CH`, the zero-dimensional Gruenhage–Nyikos space has
cardinality `𝔠`. -/
theorem gruenhageNyikosZd_cardinalityContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) :
    #(GruenhageNyikosZd.Space hMA hnotCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(GruenhageNyikosZd.Space hMA hnotCH) := by
    let p0 : GruenhageNyikos.PartialDoubleArrow GruenhageNyikos.denseQ :=
      ⟨toLex ((0 : ℝ), true), ⟨⟨le_rfl, zero_le_one⟩, fun h ↦ by cases h⟩⟩
    let emb : Icc (0 : ℝ) 1 → GruenhageNyikosZd.Space hMA hnotCH := fun x ↦
      (⟨toLex (x.val, true), ⟨x.property, fun h ↦ by cases h⟩⟩, p0)
    have hemb : Injective emb := by
      intro x y h
      have h1 := congrArg (fun p ↦ (ofLex p.1.val).1) h
      exact Subtype.ext h1
    calc
      𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(GruenhageNyikosZd.Space hMA hnotCH) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm (GruenhageNyikosZd.cardinalityAtMostContinuum (hMA := hMA) (hnotCH := hnotCH))
    hge

/-! ## 11. `irred-suslin-fedorchuk-77` -/

/-- Under `ST + 𝔰 = ℵ₁ + 2^{ℵ₁} = 𝔠`, the irreducible Suslin–Fedorchuk compactum has
cardinality `𝔠`. -/
theorem irredSuslinFedorchuk77_cardinalityContinuum
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(IrredSuslinFedorchuk77.Space hST hs h2) = 𝔠 := by
  have hge : 𝔠 ≤ #(IrredSuslinFedorchuk77.Space hST hs h2) := by
    have : Infinite (IrredSuslinFedorchuk77.IrredFactor hST hs) :=
      IrredSuslinFedorchuk77.irredFactor_infinite hST hs
    have hfactor : 𝔠 ≤ #(IrredSuslinFedorchuk77.IrredFactor hST hs) :=
      continuum_le_mk_of_compact_t2_no_conv_seq
        (IrredSuslinFedorchuk77.irredFactor_not_hasNontrivialConvergentSequence hST hs)
    obtain ⟨y₀⟩ := Fedorchuk77SepZd.nonempty hs h2
    have hinj : Injective (fun x : IrredSuslinFedorchuk77.IrredFactor hST hs ↦
        (⟨x, y₀⟩ : IrredSuslinFedorchuk77.Space hST hs h2)) :=
      fun _ _ h ↦ congrArg IrredSuslinFedorchuk77.Space.fst h
    exact hfactor.trans (Cardinal.mk_le_of_injective hinj)
  exact le_antisymm (IrredSuslinFedorchuk77.cardinalityAtMostContinuum hST hs h2) hge

/-! ## 12. `kunen-ch-corson-compactum` -/

/-- Under CH, Kunen's Corson compactum has cardinality `𝔠`. -/
theorem kunenChCorson_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorson.Space hCH) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le hCH
    (KunenChCorson.not_countable (h := hCH))
    (KunenChCorson.cardinalityAtMostContinuum (h := hCH))

/-! ## 13. `kunen-ch-corson-cube` -/

/-- Under CH, the cube of Kunen's Corson compactum has cardinality `𝔠`. -/
theorem kunenChCorsonCube_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorsonCube.Space hCH) = 𝔠 := by
  change #((KunenChCorson.Space hCH × KunenChCorson.Space hCH) × KunenChCorson.Space hCH) = 𝔠
  have hc : #(KunenChCorson.Space hCH) = 𝔠 := kunenChCorson_cardinalityContinuum hCH
  rw [Cardinal.mk_prod, Cardinal.mk_prod]
  simp only [Cardinal.lift_id, hc, Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]

/-! ## 14. `kunen-ch-corson-diag-quot-prod-seq` -/

/-- Under CH, the diagonal-quotient product with a convergent sequence over Kunen's Corson
compactum has cardinality `𝔠`. -/
theorem kunenChCorsonDiagQuotProdSeq_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorsonDiagQuotProdSeq.Space hCH) = 𝔠 := by
  classical
  change #(CorsonDiagQuot.Space (KunenChCorson.Space hCH) × OnePoint ℕ) = 𝔠
  have hc : #(KunenChCorson.Space hCH) = 𝔠 := kunenChCorson_cardinalityContinuum hCH
  have hle_q : #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) ≤ 𝔠 := by
    have hsurj : Surjective (CorsonDiagQuot.quot (KunenChCorson.Space hCH)) :=
      fun ⟨_, ⟨p, hp⟩⟩ ↦ ⟨p, Subtype.ext hp⟩
    calc
      #(CorsonDiagQuot.Space (KunenChCorson.Space hCH))
          ≤ #(KunenChCorson.Space hCH × KunenChCorson.Space hCH) :=
        Cardinal.mk_le_of_surjective hsurj
      _ = 𝔠 := by
        rw [Cardinal.mk_prod]
        simp only [Cardinal.lift_id, hc, Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
  have hge_q : 𝔠 ≤ #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) := by
    obtain ⟨x₀⟩ := KunenChCorson.nonempty (h := hCH)
    let S := {x : KunenChCorson.Space hCH // x ≠ x₀}
    let emb : S → CorsonDiagQuot.Space (KunenChCorson.Space hCH) :=
      fun x ↦ CorsonDiagQuot.quot (KunenChCorson.Space hCH) (x.val, x₀)
    have hemb : Injective emb := by
      intro x y h
      have hphi := congrArg Subtype.val h
      dsimp only [emb, CorsonDiagQuot.quot] at hphi
      rw [CorsonDiagQuot.phi_eq_iff (CorsonDiagQuot.isEmbedding_emb _).injective] at hphi
      rcases hphi with hpair | ⟨hx0, _⟩
      · exact Subtype.ext (congrArg Prod.fst hpair)
      · exact False.elim (x.property hx0)
    have hS : #S = 𝔠 := by
      have hadd : #S + 1 = #(KunenChCorson.Space hCH) := by
        have e : S ⊕ Unit ≃ KunenChCorson.Space hCH :=
          { toFun := Sum.elim Subtype.val (fun _ ↦ x₀)
            invFun := fun x ↦ if hx : x = x₀ then Sum.inr () else Sum.inl ⟨x, hx⟩
            left_inv := by
              rintro (⟨x, hx⟩ | ⟨⟩)
              · simp [hx]
              · simp
            right_inv := by
              intro x; by_cases hx : x = x₀ <;> simp [hx] }
        rw [← Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_punit]
        simp only [Cardinal.lift_id]
      rw [hc] at hadd
      by_contra hne
      have hlt : #S < 𝔠 :=
        lt_of_le_of_ne ((Cardinal.mk_le_of_injective Subtype.val_injective).trans hc.le) hne
      have : #S + 1 < 𝔠 := Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hlt
        (lt_of_lt_of_le (by norm_num : (1 : Cardinal.{0}) < ℵ₀) Cardinal.aleph0_lt_continuum.le)
      exact ne_of_lt this hadd
    exact hS ▸ Cardinal.mk_le_of_injective hemb
  have hq : #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) = 𝔠 := le_antisymm hle_q hge_q
  have hnat : #(OnePoint ℕ) = ℵ₀ := by
    have e : OnePoint ℕ ≃ Option ℕ := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_nat, Cardinal.add_one_eq le_rfl]
  rw [Cardinal.mk_prod]
  simp only [Cardinal.lift_id, hq, hnat]
  exact Cardinal.mul_eq_left Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le
    Cardinal.aleph0_ne_zero

/-! ## 15. `lexicographic-interval-cantor` -/

/-- The lexicographic product `[0, 1] ×ₗ C` has cardinality `𝔠`. -/
theorem lexicographicIntervalCantor_cardinalityContinuum :
    #(LexicographicIntervalCantor.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(LexicographicIntervalCantor.Space) := by
    let c0 : LexicographicIntervalCantor.Cantor := ⟨0, zero_mem_cantorSet⟩
    let emb : unitInterval → LexicographicIntervalCantor.Space :=
      fun x ↦ toLex (x, c0)
    have hemb : Injective emb := fun _ _ h ↦ congrArg Prod.fst (congrArg ofLex h)
    calc
      𝔠 = #unitInterval := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(LexicographicIntervalCantor.Space) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm LexicographicIntervalCantor.cardinalityAtMostContinuum hge

/-! ## 16. `luzin-compact-s-space` -/

/-- Under CH, the Luzin compact S-space has cardinality `𝔠`. -/
theorem luzinCompactS_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(LuzinCompactS.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(LuzinCompactS.Space hCH) := by
    let emb : (ℕ → Bool) → LuzinCompactS.Space hCH := fun c ↦ ⟨Sum.inr c⟩
    have hemb : Injective emb := fun _ _ h ↦ Sum.inr.inj (congrArg LuzinCompactS.Space.toSum h)
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective hemb
  exact le_antisymm (LuzinCompactS.cardinalityAtMostContinuum (hCH := hCH)) hge

/-! ## 17. `measure-algebra-two-to-c` -/

/-- The Stone space of the measure algebra on `{0, 1}^{2^𝔠}` has cardinality strictly greater
than `2^𝔠`. -/
theorem measureAlgebraTwoToC_not_cardinalityAtMostTwoToC :
    ¬ (#(MeasureAlgebraTwoToC.Space) ≤ 2 ^ 𝔠) := by
  classical
  have : CompactSpace MeasureAlgebraTwoToC.Space := MeasureAlgebraTwoToC.compactSpace
  let lit : (MeasureAlgebraTwoToC.Idx → Bool) → MeasureAlgebraTwoToC.Idx →
      MeasureAlgebraTwoToC.MeasureAlg := fun f i ↦
    if f i = true then
      MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)
        (MeasureAlgebraTwoToC.measurableSet_cyl i)
    else
      MeasureAlgebraTwoToC.MeasureAlg.compl
        (MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)
          (MeasureAlgebraTwoToC.measurableSet_cyl i))
  have hex : ∀ f : MeasureAlgebraTwoToC.Idx → Bool,
      ∃ φ : MeasureAlgebraTwoToC.Space, ∀ i, φ ∈ MeasureAlgebraTwoToC.clopen (lit f i) := by
    intro f
    have hne : (⋂ F : Finset MeasureAlgebraTwoToC.Idx,
        ⋂ i ∈ F, MeasureAlgebraTwoToC.clopen (lit f i)).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (ι := Finset MeasureAlgebraTwoToC.Idx)
        (t := fun F ↦ ⋂ i ∈ F, MeasureAlgebraTwoToC.clopen (lit f i)) ?_ ?_ ?_ ?_
      · intro F₁ F₂
        refine ⟨F₁ ∪ F₂, ?_, ?_⟩
        · exact biInter_subset_biInter_left Finset.subset_union_left
        · exact biInter_subset_biInter_left Finset.subset_union_right
      · intro F
        let S : Set MeasureAlgebraTwoToC.Ω :=
          Set.pi (F : Set MeasureAlgebraTwoToC.Idx) (fun i ↦ {f i})
        have hSm : MeasurableSet S :=
          MeasurableSet.pi F.countable_toSet (fun i _ ↦ measurableSet_singleton (f i))
        have hμS : MeasureAlgebraTwoToC.μ S = ∏ _i ∈ F, (1 / 2 : ENNReal) := by
          rw [MeasureAlgebraTwoToC.μ, MeasureTheory.Measure.infinitePi_pi
            (fun _ : MeasureAlgebraTwoToC.Idx ↦ MeasureAlgebraTwoToC.coin)
            (fun i _ ↦ measurableSet_singleton (f i))]
          refine Finset.prod_congr rfl fun i _ ↦ ?_
          cases f i <;> simp [MeasureAlgebraTwoToC.coin]
        let a : MeasureAlgebraTwoToC.MeasureAlg := MeasureAlgebraTwoToC.MeasureAlg.mk S hSm
        have ha_ne : a ≠ MeasureAlgebraTwoToC.MeasureAlg.bot := by
          intro hbot
          have h0 := (MeasureAlgebraTwoToC.MeasureAlg.val_eq_zero_iff a).2 hbot
          rw [MeasureAlgebraTwoToC.MeasureAlg.val_mk, hμS] at h0
          have hpos : (0 : ENNReal) < ∏ _i ∈ F, (1 / 2 : ENNReal) := by
            rw [Finset.prod_const]
            exact ENNReal.pow_pos (by norm_num) _
          have hne_top : (∏ _i ∈ F, (1 / 2 : ENNReal)) ≠ ⊤ := by
            rw [Finset.prod_const]
            exact ENNReal.pow_ne_top (by norm_num)
          exact ne_of_gt (ENNReal.toReal_pos (ne_of_gt hpos) hne_top) h0
        obtain ⟨φ, hφ⟩ := MeasureAlgebraTwoToC.exists_mem_clopen ha_ne
        refine ⟨φ, mem_iInter₂.2 fun i hi ↦ ?_⟩
        have hsub : S ⊆ if f i = true then MeasureAlgebraTwoToC.cyl i
            else (MeasureAlgebraTwoToC.cyl i)ᶜ := by
          intro ω hω
          have hiω : ω i = f i := hω i hi
          cases hfi : f i
          · simp [MeasureAlgebraTwoToC.cyl, hiω, hfi]
          · simp [MeasureAlgebraTwoToC.cyl, hiω, hfi]
        have hle : MeasureAlgebraTwoToC.MeasureAlg.le a (lit f i) := by
          cases hfi : f i
          · simp only [lit, hfi, Bool.false_eq_true, ite_false]
            change MeasureAlgebraTwoToC.MeasureAlg.le
              (MeasureAlgebraTwoToC.MeasureAlg.mk S hSm)
              (MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)ᶜ
                (MeasureAlgebraTwoToC.measurableSet_cyl i).compl)
            rw [MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero]
            have hemp : S \ (MeasureAlgebraTwoToC.cyl i)ᶜ = ∅ :=
              Set.sdiff_eq_empty.2 fun ω hω ↦ by simpa [hfi] using hsub hω
            rw [hemp, MeasureTheory.measure_empty]
          · simp only [lit, hfi, ite_true]
            rw [MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero]
            have hemp : S \ MeasureAlgebraTwoToC.cyl i = ∅ :=
              Set.sdiff_eq_empty.2 fun ω hω ↦ by simpa [hfi] using hsub hω
            rw [hemp, MeasureTheory.measure_empty]
        exact MeasureAlgebraTwoToC.clopen_mono hle hφ
      · intro F
        exact (isClosed_biInter fun i _ ↦
          (MeasureAlgebraTwoToC.isClopen_clopen (lit f i)).isClosed).isCompact
      · intro F
        exact isClosed_biInter fun i _ ↦
          (MeasureAlgebraTwoToC.isClopen_clopen (lit f i)).isClosed
    obtain ⟨φ, hφ⟩ := hne
    refine ⟨φ, fun i ↦ ?_⟩
    have hmem := mem_iInter.1 hφ ({i} : Finset MeasureAlgebraTwoToC.Idx)
    exact mem_iInter₂.1 hmem i (Finset.mem_singleton_self i)
  choose Φ hΦ using hex
  have hΦ_inj : Injective Φ := by
    intro f g hfg
    funext i
    have hf := hΦ f i
    have hg := hΦ g i
    rw [hfg] at hf
    cases hfi : f i <;> cases hgi : g i
    · rfl
    · simp only [lit, hfi, Bool.false_eq_true, ite_false,
        MeasureAlgebraTwoToC.clopen_compl] at hf
      simp only [lit, hgi, ite_true] at hg
      exact False.elim (hf hg)
    · simp only [lit, hfi, ite_true] at hf
      simp only [lit, hgi, Bool.false_eq_true, ite_false,
        MeasureAlgebraTwoToC.clopen_compl] at hg
      exact False.elim (hg hf)
    · rfl
  have hge : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) ≤ #(MeasureAlgebraTwoToC.Space) := by
    calc
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) = #(MeasureAlgebraTwoToC.Idx → Bool) := by
        rw [Cardinal.mk_arrow, Cardinal.mk_bool, MeasureAlgebraTwoToC.Idx,
          Cardinal.mk_set, Cardinal.mk_real, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ #(MeasureAlgebraTwoToC.Space) := Cardinal.mk_le_of_injective hΦ_inj
  exact not_le_of_gt ((Cardinal.cantor ((2 : Cardinal.{0}) ^ 𝔠)).trans_le hge)

/-! ## 18. `mrowka-qset-compact` -/

/-- Under `MA(σ-centred) + ¬CH`, the Mrówka Q-set compactum has cardinality strictly less
than `𝔠`. -/
theorem mrowkaQSetCompact_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) :
    #(MrowkaQSetCompact.Space hMA hNCH) < 𝔠 := by
  have hcard : #(MrowkaQSetCompact.Space hMA hNCH) = ℵ₁ := by
    have e : MrowkaQSetCompact.Space hMA hNCH ≃
        Option (MrowkaQSetConstruction.MrowkaQSet MrowkaQSetConstruction.cantorQ) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option,
      Cardinal.mk_congr (MrowkaQSetConstruction.MrowkaQSet.equivSum
        (Q := MrowkaQSetConstruction.cantorQ)),
      Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, MrowkaQSetConstruction.cantorQ_card]
    have h1 : #(List Bool) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hsum : #(List Bool) + ℵ₁ = ℵ₁ := by
      refine le_antisymm ?_ le_add_self
      exact Cardinal.add_le_of_le (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (h1.trans (le_of_lt Cardinal.aleph0_lt_aleph_one)) le_rfl
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard hNCH

/-! ## 19. `nsv-gamma-n-compact` -/

/-- Under `MA(ℵ₁)` and an NSV tower, the NSV `γN`-compactum has cardinality strictly less
than `𝔠`. -/
theorem nsvGammaNCompact_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    (hNSV : OrdinalCombinatorics.ExistsNSVTower) :
    #(NsvGammaNCompact.Space hMA hNSV) < 𝔠 := by
  have hcard : #(NsvGammaNCompact.Space hMA hNSV) = ℵ₁ := by
    have e : NsvGammaNCompact.Space hMA hNSV ≃ Option (ℕ ⊕ OmegaOne) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, OrdinalCardinalities.omegaOne]
    have hsum : ℵ₀ + ℵ₁ = ℵ₁ :=
      Cardinal.add_eq_right (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (le_of_lt Cardinal.aleph0_lt_aleph_one)
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard
    (Forcing.not_ch_of_martinsAxiomKappa_aleph1 hMA)

/-! ## 20. `nsv-gamma-n-compact-sigma-centred` -/

/-- Under `MA(σ-centred) + ¬CH` and a `σ`-centred NSV tower, the `γN`-compactum has
cardinality strictly less than `𝔠`. -/
theorem nsvGammaNCompactSigmaCentred_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hNSV : OrdinalCombinatorics.ExistsSigmaCentredNSVTower) :
    #(NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV) < 𝔠 := by
  have hcard : #(NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV) = ℵ₁ := by
    have e : NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV ≃
        Option (ℕ ⊕ OmegaOne) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, OrdinalCardinalities.omegaOne]
    have hsum : ℵ₀ + ℵ₁ = ℵ₁ :=
      Cardinal.add_eq_right (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (le_of_lt Cardinal.aleph0_lt_aleph_one)
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard hNotCH

/-! ## 21. `nyikos-bella-ch-radial` -/

/-- Under CH, the Nyikos–Bella radial compactum has cardinality `𝔠`. -/
theorem nyikosBellaChRadial_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(NyikosBellaChRadial.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(NyikosBellaChRadial.Space hCH) := by
    let emb : OmegaOne → NyikosBellaChRadial.Space hCH :=
      fun α ↦ OnePoint.some (Sum.inr α)
    have hemb : Injective emb := fun _ _ h ↦ Sum.inr.inj (OnePoint.coe_injective h)
    calc
      𝔠 = ℵ₁ := hCH
      _ = #OmegaOne := OrdinalCardinalities.omegaOne.symm
      _ ≤ #(NyikosBellaChRadial.Space hCH) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm (NyikosBellaChRadial.cardinalityAtMostContinuum hCH) hge

/-! ## 22. `ostaszewski-compactification` -/

/-- Under `◇`, the one-point compactification of the Ostaszewski space has cardinality `𝔠`. -/
theorem ostaszewskiCompact_cardinalityContinuum (h : OrdinalCombinatorics.Diamond) :
    #(Ostaszewski.OstaszewskiCompact h) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le
    (OrdinalCombinatorics.Diamond.continuum_hypothesis h)
    (Ostaszewski.not_countable_ostaszewskiCompact h)
    (Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact h)

/-! ## 23. `stone-cech-omega-one` -/

/-- Under `2^{ℵ₁} = 𝔠`, `βD(ω₁)` has cardinality at most `2^𝔠`. -/
theorem stoneCechOmegaOne_cardinalityAtMostTwoToC_of_two_pow_aleph_one
    (h : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(StoneCechOmegaOne.Space) ≤ 2 ^ 𝔠 := by
  change #(Ultrafilter OmegaOne) ≤ 2 ^ 𝔠
  rw [Cardinal.mk_ultrafilter_of_infinite, OrdinalCardinalities.omegaOne, h]

/-- Under CH, `βD(ω₁)` has cardinality strictly greater than `2^𝔠`. -/
theorem stoneCechOmegaOne_not_cardinalityAtMostTwoToC_of_ch
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ (#(StoneCechOmegaOne.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Ultrafilter OmegaOne) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_ultrafilter_of_infinite, OrdinalCardinalities.omegaOne, ← hCH]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 24. `stone-cech-uncountable` -/

/-- `βD(𝔠)` has cardinality strictly greater than `2^𝔠`. -/
theorem stoneCechUncountable_not_cardinalityAtMostTwoToC :
    ¬ (#(StoneCechUncountable.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Ultrafilter ℝ) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_real]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 25. `suslin-double-arrow` -/

/-- Under a binary Souslin tree, the Suslin double arrow has cardinality `𝔠`. -/
theorem suslinDoubleArrow_cardinalityContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinDoubleArrow.ConditionalSpace h) = 𝔠 := by
  have hge : 𝔠 ≤ #(SuslinDoubleArrow.ConditionalSpace h) := by
    let L := SuslinLine.chosenLine h
    let emb : SuslinDoubleArrow.Base L → SuslinDoubleArrow.Space L := fun x ↦
      if hx : x = ⊤ then
        ⟨toLex (⊤, false),
          ⟨Prod.Lex.toLex_le_toLex.2 (Or.inl (SuslinDoubleArrow.bot_lt_top_base L)), le_rfl⟩⟩
      else
        ⟨toLex (x, true),
          ⟨Prod.Lex.toLex_le_toLex.2 (if hbot : x = ⊥ then Or.inr ⟨hbot.symm, le_rfl⟩
            else Or.inl (bot_lt_iff_ne_bot.2 hbot)),
          Prod.Lex.toLex_le_toLex.2 (Or.inl (lt_top_iff_ne_top.2 hx))⟩⟩
    have hemb : Injective emb := by
      intro x y hxy
      have h1 := congrArg (fun p ↦ (ofLex p.val).1) hxy
      by_cases hx : x = ⊤ <;> by_cases hy : y = ⊤
      · exact hx.trans hy.symm
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
        exact False.elim (hy h1.symm)
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
        exact h1
    exact (continuum_le_mk_suslinBase L).trans (Cardinal.mk_le_of_injective hemb)
  exact le_antisymm (SuslinDoubleArrow.cardinalityAtMostContinuum _) hge

/-! ## 26. `suslin-parovicenko-zero-dim` -/

/-- Under a binary Souslin tree, the zero-dimensional Suslin–Parovičenko compactum has
cardinality `𝔠`. -/
theorem suslinParovicenkoZeroDim_cardinalityContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinParovicenkoZeroDim.Space h) = 𝔠 := by
  have hge : 𝔠 ≤ #(SuslinParovicenkoZeroDim.Space h) := by
    have h1 : 𝔠 ≤ #(SuslinPartialDoubleArrow.Space h) :=
      (continuum_le_mk_suslinBase (SuslinLine.chosenLine h)).trans
        (Cardinal.mk_le_of_surjective (SuslinPartialDoubleArrow.surjective_proj (h := h)))
    exact h1.trans (Cardinal.mk_le_of_injective BetaNatCompactification.remPt_injective)
  exact le_antisymm (SuslinParovicenkoZeroDim.cardinalityAtMostContinuum (h := h)) hge

/-! ## 27. `todorcevic-corson-compact` -/

/-- Todorčević's Corson non-Eberlein compactum has cardinality `𝔠`. -/
theorem todorcevicCorsonCompact_cardinalityContinuum :
    #(TodorcevicCorsonCompact.Space) = 𝔠 := by
  classical
  have hge : 𝔠 ≤ #(TodorcevicCorsonCompact.Space) := by
    let singletonT : ℝ → TodorcevicCorsonCompact.T := fun r ↦
      ⟨{(0, r)}, by
        refine ⟨Set.injOn_singleton _ _, ?_, ⟨0, by simp⟩⟩
        simp⟩
    let emb : ℝ → TodorcevicCorsonCompact.Space := fun r ↦
      ⟨fun t ↦ decide (t ≤ singletonT r), by
        refine ⟨?_, ?_⟩
        · intro s t hs ht
          simp only [decide_eq_true_eq] at hs ht
          have hsub_s : s.val ⊆ {(0, r)} := hs.1
          have hsub_t : t.val ⊆ {(0, r)} := ht.1
          rcases Set.subset_singleton_iff_eq.1 hsub_s with hs0 | hs1
          · left
            exact ⟨hs0 ▸ empty_subset _, fun _ h ↦ False.elim (by rw [hs0] at h; exact h)⟩
          · rcases Set.subset_singleton_iff_eq.1 hsub_t with ht0 | ht1
            · right
              exact ⟨ht0 ▸ empty_subset _, fun _ h ↦ False.elim (by rw [ht0] at h; exact h)⟩
            · left
              exact le_of_eq (Subtype.ext (hs1.trans ht1.symm))
        · intro s t ht hst
          simp only [decide_eq_true_eq] at ht ⊢
          exact hst.trans ht⟩
    have hemb : Injective emb := by
      intro r₁ r₂ hEq
      have h1 : (emb r₁).val (singletonT r₁) = true := by simp [emb]
      have h2 : (emb r₂).val (singletonT r₁) = true := by rw [← hEq]; exact h1
      simp only [emb, decide_eq_true_eq] at h2
      have hmem : ((0 : ℝ), r₁) ∈ ({((0 : ℝ), r₂)} : Set (ℝ × ℝ)) := h2.1 (mem_singleton _)
      exact (Prod.mk.inj hmem).2
    calc
      𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #(TodorcevicCorsonCompact.Space) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm TodorcevicCorsonCompact.cardinalityAtMostContinuum hge

/-! ## 28. `todorcevic-strong-s-prod-seq` -/

/-- `TodorcevicStrongSProdSeq.Space` has cardinality `ℵ₁`. -/
theorem todorcevicStrongSProdSeq_cardinality : #(TodorcevicStrongSProdSeq.Space) = ℵ₁ := by
  change #(OnePoint TodorcevicStrongSSpace × OnePoint ℕ) = ℵ₁
  have h1 : #(OnePoint TodorcevicStrongSSpace) = ℵ₁ := by
    have e : OnePoint TodorcevicStrongSSpace ≃ Option TodorcevicStrongSSpace := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, TodorcevicStrongSSpace.cardinality,
      Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  have h2 : #(OnePoint ℕ) = ℵ₀ := by
    have e : OnePoint ℕ ≃ Option ℕ := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_nat, Cardinal.add_one_eq le_rfl]
  rw [Cardinal.mk_prod]
  simp only [Cardinal.lift_id, h1, h2]
  exact Cardinal.mul_eq_left (le_of_lt Cardinal.aleph0_lt_aleph_one)
    (le_of_lt Cardinal.aleph0_lt_aleph_one) Cardinal.aleph0_ne_zero

/-! ## 29. `van-mill-pol-baire-space` -/

/-- The van Mill–Pol Baire space has cardinality `𝔠`. -/
theorem vanMillPolBaireSpace_cardinalityContinuum :
    #(OpenProblemFrontierSpaces.VanMillPolBaireSpace) = 𝔠 := by
  classical
  let e : OpenProblemFrontierSpaces.VanMillPolBaireSpace ≃ (ℕ → OmegaOne) :=
    { toFun := Sum.elim
        (fun f n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f.val n))
        (fun f n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f.val n))
      invFun := fun f ↦
        let g : ℕ → OpenProblems.Solutions.StationaryBaire.DOmega :=
          fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm (f n)
        if h : OpenProblems.Solutions.StationaryBaire.seqSup g ∈
            OpenProblemFrontierSpaces.vanMillPolStationary then
          Sum.inl ⟨g, h⟩
        else
          Sum.inr ⟨g, h⟩
      left_inv := by
        rintro (⟨f, hf⟩ | ⟨f, hf⟩)
        · have hg : (fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm
              (OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f n))) = f :=
            funext fun n ↦ Equiv.symm_apply_apply _ _
          dsimp only [Sum.elim_inl]
          rw [dite_eq_left (by rwa [hg])]
          simp
        · have hg : (fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm
              (OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f n))) = f :=
            funext fun n ↦ Equiv.symm_apply_apply _ _
          dsimp only [Sum.elim_inr]
          rw [dite_eq_right (by rw [hg]; exact hf)]
          simp
      right_inv := by
        intro f
        dsimp only
        split_ifs <;> funext n <;> exact Equiv.apply_symm_apply _ _ }
  rw [Cardinal.mk_congr e, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  refine le_antisymm ?_ ?_
  · calc
      ℵ₁ ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right Cardinal.aleph_one_le_continuum
      _ = 𝔠 := Cardinal.continuum_power_aleph0
  · rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_right
      (le_trans (by norm_num : (2 : Cardinal.{0}) ≤ ℵ₀) (le_of_lt Cardinal.aleph0_lt_aleph_one))

end TopologyByExample.CardinalityOnlyMainClosures
