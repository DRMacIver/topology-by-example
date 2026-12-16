/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Piecewise
import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Subpath
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcLikeCharacterization
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer019
public import TopologyByExample.Theorems.Consolidated.SobolewskiContinuumPart02
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TbeOp4000Part02
public import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.MillerLocalSubcontinua
public import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinua`

Consolidated from 22 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: PyrihSineCurveLocalSeparating.lean
section _Consolidated_001

/-!
# Resolution of `TBE-OP-4446` and `TBE-OP-4205` (Pyrih 2000)

Pavel Pyrih (2000), *"Local separating points and arcwise connectedness"*, An. Ştiinţ. Univ. Al. I.
Cuza Iaşi. Mat. (N.S.) **46** (2000), no. 1, 39–46, disproved Tymchatyn's Problems 67 and 68 from
the Houston Problem Book (`TBE-OP-4446` and `TBE-OP-4205`): the closed topologist's sine curve
$\bar{S} = (\{0\} \times [-1, 1]) \cup \{(x, \sin(1/x)) : 0 < x \le 1\}$ is a metric continuum
that is not arcwise connected, yet for every nontrivial subcontinuum $C \subseteq \bar{S}$, the set
$L(C)$ of local separating points of $C$ is homeomorphic to an open interval $(r, s)$.

Consequently, for every nontrivial subcontinuum $C \subseteq \bar{S}$:
1. $L(C)$ is connected (refuting `TBE-OP-4205`), and
2. $L(C)$ cannot be partitioned into countably many pairwise disjoint closed subsets of $C$ — since
   each such subset is compact in $C$ and hence maps to a compact subset of $(r, s)$, adjoining
   $\{r\}$ and $\{s\}$ would yield a countable closed partition of $[r, s]$, contradicting
   Sierpiński's theorem (refuting `TBE-OP-4446`).

## Main results

* `not_tymchatynConnectedLocalSeparatingPointsArcwiseConnected` (`TBE-OP-4205`)
* `not_tymchatynLocalSeparatingPointsNotCountableClosedUnion` (`TBE-OP-4446`)

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Real
open TopologyByExample TopologyByExample.SineCurves TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.PyrihSineCurveLocalSeparating

private abbrev X : Type := ClosedTopologistsSineCurve

/-! ### General helpers on mutually separated sets and local separating points -/

private theorem not_inter_both_of_isPreconnected {Y : Type*} [TopologicalSpace Y]
    {S A B : Set Y} (hS : IsPreconnected S) (hAB : AreMutuallySeparated A B)
    (hsub : S ⊆ A ∪ B) (hSA : (S ∩ A).Nonempty) (hSB : (S ∩ B).Nonempty) : False := by
  have h1 : S ⊆ (closure B)ᶜ ∪ (closure A)ᶜ := by
    intro y hy
    rcases hsub hy with hA | hB
    · exact Or.inl (Set.disjoint_left.1 hAB.2 hA)
    · exact Or.inr (Set.disjoint_right.1 hAB.1 hB)
  have h2 : (S ∩ ((closure B)ᶜ ∩ (closure A)ᶜ)).Nonempty := by
    have hA' : (S ∩ (closure B)ᶜ).Nonempty := by
      obtain ⟨a, haS, haA⟩ := hSA
      exact ⟨a, haS, Set.disjoint_left.1 hAB.2 haA⟩
    have hB' : (S ∩ (closure A)ᶜ).Nonempty := by
      obtain ⟨b, hbS, hbB⟩ := hSB
      exact ⟨b, hbS, Set.disjoint_right.1 hAB.1 hbB⟩
    exact hS _ _ isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl h1 hA' hB'
  obtain ⟨y, hyS, hyB, hyA⟩ := h2
  rcases hsub hyS with hA | hB
  · exact hyA (subset_closure hA)
  · exact hyB (subset_closure hB)

private theorem isOpen_of_mutuallySeparated_union {Y : Type*} [TopologicalSpace Y]
    {U A B : Set Y} (hU : IsOpen U) (hAB : AreMutuallySeparated A B) (hEq : A ∪ B = U) :
    IsOpen A := by
  have hA : A = U \ closure B := by
    ext y
    constructor
    · intro hyA
      refine ⟨hEq ▸ Or.inl hyA, Set.disjoint_left.1 hAB.2 hyA⟩
    · rintro ⟨hyU, hyB⟩
      rw [← hEq] at hyU
      rcases hyU with h | h
      · exact h
      · exact (hyB (subset_closure h)).elim
  rw [hA]
  exact hU.sdiff isClosed_closure

private theorem mem_connectedComponentIn_image_of_homeomorph {Y Z : Type*}
    [TopologicalSpace Y] [TopologicalSpace Z] (e : Y ≃ₜ Z) {U : Set Y} {p x : Y}
    (hx : x ∈ connectedComponentIn U p) :
    e x ∈ connectedComponentIn (e '' U) (e p) := by
  have hconn : IsPreconnected (e '' connectedComponentIn U p) :=
    isPreconnected_connectedComponentIn.image e e.continuous.continuousOn
  have hp : p ∈ connectedComponentIn U p := by
    by_cases hpU : p ∈ U
    · exact mem_connectedComponentIn hpU
    · rw [connectedComponentIn_eq_empty hpU] at hx; exact hx.elim
  have hsub : e '' connectedComponentIn U p ⊆ e '' U :=
    image_mono (connectedComponentIn_subset U p)
  exact hconn.subset_connectedComponentIn (mem_image_of_mem e hp) hsub (mem_image_of_mem e hx)

private theorem isLocalSeparatingPoint_iff_of_homeomorph {Y Z : Type*}
    [TopologicalSpace Y] [TopologicalSpace Z] (e : Y ≃ₜ Z) (p : Y) :
    IsLocalSeparatingPoint p ↔ IsLocalSeparatingPoint (e p) := by
  constructor
  · rintro ⟨U, A, B, x, y, hU, hpU, hx, hy, hAB, hEq, hxA, hyB⟩
    refine ⟨e '' U, e '' A, e '' B, e x, e y, e.isOpenMap U hU, mem_image_of_mem e hpU,
      mem_connectedComponentIn_image_of_homeomorph e hx,
      mem_connectedComponentIn_image_of_homeomorph e hy,
      ⟨?_, ?_⟩, ?_, mem_image_of_mem e hxA, mem_image_of_mem e hyB⟩
    · rw [← e.image_closure]
      exact Set.disjoint_image_of_injective e.injective hAB.1
    · rw [← e.image_closure]
      exact Set.disjoint_image_of_injective e.injective hAB.2
    · rw [← image_union, hEq, image_sdiff e.injective, image_singleton]
  · rintro ⟨U, A, B, x, y, hU, hpU, hx, hy, hAB, hEq, hxA, hyB⟩
    have hx' := mem_connectedComponentIn_image_of_homeomorph e.symm hx
    have hy' := mem_connectedComponentIn_image_of_homeomorph e.symm hy
    rw [e.symm_apply_apply] at hx' hy'
    refine ⟨e.symm '' U, e.symm '' A, e.symm '' B, e.symm x, e.symm y,
      e.symm.isOpenMap U hU, ?_, hx', hy', ⟨?_, ?_⟩, ?_,
      mem_image_of_mem e.symm hxA, mem_image_of_mem e.symm hyB⟩
    · simpa using mem_image_of_mem e.symm hpU
    · rw [← e.symm.image_closure]
      exact Set.disjoint_image_of_injective e.symm.injective hAB.1
    · rw [← e.symm.image_closure]
      exact Set.disjoint_image_of_injective e.symm.injective hAB.2
    · rw [← image_union, hEq, image_sdiff e.symm.injective, image_singleton, e.symm_apply_apply]

/-! ### Local separating points of a closed interval `[a, b]` -/

private theorem isLocalSeparatingPoint_Icc_iff {a b : ℝ} (hab : a < b) (p : Icc a b) :
    IsLocalSeparatingPoint p ↔ a < p.val ∧ p.val < b := by
  constructor
  · rintro ⟨U, A, B, x, y, _hU, _hpU, hx, hy, hAB, hEq, hxA, hyB⟩
    have hsub : connectedComponentIn U p \ {p} ⊆ A ∪ B := by
      rw [hEq]
      exact sdiff_subset_sdiff_left (connectedComponentIn_subset U p)
    have hxne : x ≠ p := fun h ↦ (hEq ▸ Or.inl hxA : x ∈ U \ {p}).2 h
    have hyne : y ≠ p := fun h ↦ (hEq ▸ Or.inr hyB : y ∈ U \ {p}).2 h
    have hK_img : IsPreconnected ((Subtype.val : Icc a b → ℝ) '' connectedComponentIn U p) :=
      isPreconnected_connectedComponentIn.image _ continuous_subtypeVal.continuousOn
    refine ⟨lt_of_le_of_ne p.property.1 ?_, lt_of_le_of_ne p.property.2 ?_⟩
    · intro hpa
      have hdiff_img : IsPreconnected
          ((Subtype.val : Icc a b → ℝ) '' (connectedComponentIn U p \ {p})) := by
        rw [image_sdiff Subtype.val_injective, image_singleton, ← hpa]
        intro u v hu hv huv ⟨z1, ⟨hz1K, hz1ne⟩, hz1u⟩ ⟨z2, ⟨hz2K, hz2ne⟩, hz2v⟩
        have hz1_gt : a < z1 := lt_of_le_of_ne (by
          obtain ⟨q, -, rfl⟩ := hz1K; exact q.property.1) (Ne.symm hz1ne)
        have hz2_gt : a < z2 := lt_of_le_of_ne (by
          obtain ⟨q, -, rfl⟩ := hz2K; exact q.property.1) (Ne.symm hz2ne)
        have hminK : min z1 z2 ∈ (Subtype.val : Icc a b → ℝ) '' connectedComponentIn U p := by
          rcases min_choice z1 z2 with h | h <;> rw [h]
          · exact hz1K
          · exact hz2K
        have hmaxK : max z1 z2 ∈ (Subtype.val : Icc a b → ℝ) '' connectedComponentIn U p := by
          rcases max_choice z1 z2 with h | h <;> rw [h]
          · exact hz1K
          · exact hz2K
        have hIcc_sub : Icc (min z1 z2) (max z1 z2) ⊆
            (Subtype.val : Icc a b → ℝ) '' connectedComponentIn U p \ {a} := by
          intro t ht
          exact ⟨hK_img.Icc_subset hminK hmaxK ht,
            ne_of_gt (lt_of_lt_of_le (lt_min hz1_gt hz2_gt) ht.1)⟩
        obtain ⟨t, ht, htu, htv⟩ := isPreconnected_Icc u v hu hv (hIcc_sub.trans huv)
          ⟨z1, ⟨min_le_left _ _, le_max_left _ _⟩, hz1u⟩
          ⟨z2, ⟨min_le_right _ _, le_max_right _ _⟩, hz2v⟩
        exact ⟨t, hIcc_sub ht, htu, htv⟩
      have hdiff : IsPreconnected (connectedComponentIn U p \ {p}) :=
        IsInducing.subtypeVal.isPreconnected_image.1 hdiff_img
      exact not_inter_both_of_isPreconnected hdiff hAB hsub
        ⟨x, ⟨hx, hxne⟩, hxA⟩ ⟨y, ⟨hy, hyne⟩, hyB⟩
    · intro hpb
      have hdiff_img : IsPreconnected
          ((Subtype.val : Icc a b → ℝ) '' (connectedComponentIn U p \ {p})) := by
        rw [image_sdiff Subtype.val_injective, image_singleton, hpb]
        intro u v hu hv huv ⟨z1, ⟨hz1K, hz1ne⟩, hz1u⟩ ⟨z2, ⟨hz2K, hz2ne⟩, hz2v⟩
        have hz1_lt : z1 < b := lt_of_le_of_ne (by
          obtain ⟨q, -, rfl⟩ := hz1K; exact q.property.2) hz1ne
        have hz2_lt : z2 < b := lt_of_le_of_ne (by
          obtain ⟨q, -, rfl⟩ := hz2K; exact q.property.2) hz2ne
        have hminK : min z1 z2 ∈ (Subtype.val : Icc a b → ℝ) '' connectedComponentIn U p := by
          rcases min_choice z1 z2 with h | h <;> rw [h]
          · exact hz1K
          · exact hz2K
        have hmaxK : max z1 z2 ∈ (Subtype.val : Icc a b → ℝ) '' connectedComponentIn U p := by
          rcases max_choice z1 z2 with h | h <;> rw [h]
          · exact hz1K
          · exact hz2K
        have hIcc_sub : Icc (min z1 z2) (max z1 z2) ⊆
            (Subtype.val : Icc a b → ℝ) '' connectedComponentIn U p \ {b} := by
          intro t ht
          exact ⟨hK_img.Icc_subset hminK hmaxK ht,
            ne_of_lt (lt_of_le_of_lt ht.2 (max_lt hz1_lt hz2_lt))⟩
        obtain ⟨t, ht, htu, htv⟩ := isPreconnected_Icc u v hu hv (hIcc_sub.trans huv)
          ⟨z1, ⟨min_le_left _ _, le_max_left _ _⟩, hz1u⟩
          ⟨z2, ⟨min_le_right _ _, le_max_right _ _⟩, hz2v⟩
        exact ⟨t, hIcc_sub ht, htu, htv⟩
      have hdiff : IsPreconnected (connectedComponentIn U p \ {p}) :=
        IsInducing.subtypeVal.isPreconnected_image.1 hdiff_img
      exact not_inter_both_of_isPreconnected hdiff hAB hsub
        ⟨x, ⟨hx, hxne⟩, hxA⟩ ⟨y, ⟨hy, hyne⟩, hyB⟩
  · rintro ⟨hap, hpb⟩
    let A : Set (Icc a b) := {q | q.val < p.val}
    let B : Set (Icc a b) := {q | p.val < q.val}
    have hA_cl : closure A ⊆ {q : Icc a b | q.val ≤ p.val} :=
      closure_minimal (fun q (hq : q.val < p.val) ↦ le_of_lt hq)
        (isClosed_le continuous_subtypeVal continuous_const)
    have hB_cl : closure B ⊆ {q : Icc a b | p.val ≤ q.val} :=
      closure_minimal (fun q (hq : p.val < q.val) ↦ le_of_lt hq)
        (isClosed_le continuous_const continuous_subtypeVal)
    have hconn : ConnectedSpace (Icc a b) :=
      isConnected_iff_connectedSpace.1 (isConnected_Icc hab.le)
    refine ⟨univ, A, B, ⟨a, le_rfl, hab.le⟩, ⟨b, hab.le, le_rfl⟩, isOpen_univ, mem_univ _,
      ?_, ?_, ⟨?_, ?_⟩, ?_, hap, hpb⟩
    · exact isPreconnected_univ.subset_connectedComponentIn (mem_univ p) Subset.rfl (mem_univ _)
    · exact isPreconnected_univ.subset_connectedComponentIn (mem_univ p) Subset.rfl (mem_univ _)
    · exact Set.disjoint_left.2 fun q hqA (hqB : p.val < q.val) ↦ not_lt_of_ge (hA_cl hqA) hqB
    · exact Set.disjoint_left.2 fun q (hqA : q.val < p.val) hqB ↦ not_lt_of_ge (hB_cl hqB) hqA
    · ext q
      simp only [A, B, mem_union, mem_ofPred_eq, Set.mem_sdiff, mem_univ, true_and,
        mem_singleton_iff]
      constructor
      · rintro (h | h) <;> intro heq <;> subst heq <;> exact lt_irrefl _ h
      · intro hne
        exact lt_or_gt_of_ne fun h ↦ hne (Subtype.ext h)

/-! ### No countable compact partition of an open interval `(r, s)` -/

private theorem not_countable_closed_union_of_homeo_Ioo {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] {L : Set Y} {r s : ℝ} (hrs : r < s)
    (e : ↥L ≃ₜ Ioo r s) (F : ℕ → Set Y)
    (hF : ∀ n, IsClosed (F n) ∧ (F n).Nonempty ∧ F n ≠ L)
    (hdisj : Pairwise (fun m n ↦ Disjoint (F m) (F n)))
    (hcov : ⋃ n, F n = L) : False := by
  let G : ℕ → Set ℝ := fun n ↦
    (Subtype.val : Ioo r s → ℝ) '' (e '' ((Subtype.val : ↥L → Y) ⁻¹' F n))
  have hG_sub : ∀ n, G n ⊆ Ioo r s := by
    intro n x hx
    obtain ⟨q, -, rfl⟩ := hx
    exact q.property
  have hG_closed : ∀ n, IsClosed (G n) := by
    intro n
    have hFn_sub : F n ⊆ L := hcov ▸ subset_iUnion F n
    have hpre_compact : IsCompact ((Subtype.val : ↥L → Y) ⁻¹' F n) := by
      rw [IsInducing.subtypeVal.isCompact_iff, image_preimage_eq_iff.2 (by simpa using hFn_sub)]
      exact (hF n).1.isCompact
    exact ((hpre_compact.image e.continuous).image continuous_subtypeVal).isClosed
  let H : ℕ → Set ℝ := fun k ↦
    match k with
    | 0 => {r}
    | 1 => {s}
    | n + 2 => G n
  have hH_closed : ∀ k, IsClosed (H k) := by
    rintro (_ | _ | n)
    · exact isClosed_singleton
    · exact isClosed_singleton
    · exact hG_closed n
  have hH_disj : Pairwise (Function.onFun Disjoint H) := by
    intro i j hij
    match i, j with
    | 0, 0 => exact (hij rfl).elim
    | 0, 1 => exact disjoint_singleton.2 hrs.ne
    | 0, n + 2 => exact disjoint_singleton_left.2 fun h ↦ (hG_sub n h).1.ne' rfl
    | 1, 0 => exact disjoint_singleton.2 hrs.ne'
    | 1, 1 => exact (hij rfl).elim
    | 1, n + 2 => exact disjoint_singleton_left.2 fun h ↦ (hG_sub n h).2.ne rfl
    | m + 2, 0 => exact disjoint_singleton_right.2 fun h ↦ (hG_sub m h).1.ne' rfl
    | m + 2, 1 => exact disjoint_singleton_right.2 fun h ↦ (hG_sub m h).2.ne rfl
    | m + 2, n + 2 =>
      have hmn : m ≠ n := fun h ↦ hij (by omega)
      refine Set.disjoint_left.2 fun x hxm hxn ↦ ?_
      obtain ⟨q1, ⟨p1, hp1, rfl⟩, rfl⟩ := hxm
      obtain ⟨q2, ⟨p2, hp2, rfl⟩, hqeq⟩ := hxn
      have hp : p1 = p2 := e.injective (Subtype.ext hqeq.symm)
      subst hp
      exact Set.disjoint_left.1 (hdisj hmn) hp1 hp2
  have hH_cov : Icc r s ⊆ ⋃ k, H k := by
    intro x hx
    rcases hx.1.eq_or_lt with rfl | hrx
    · exact mem_iUnion.2 ⟨0, rfl⟩
    · rcases hx.2.eq_or_lt with rfl | hxs
      · exact mem_iUnion.2 ⟨1, rfl⟩
      · let q : Ioo r s := ⟨x, hrx, hxs⟩
        let p : ↥L := e.symm q
        have hpL : p.val ∈ ⋃ n, F n := hcov ▸ p.property
        obtain ⟨n, hpn⟩ := mem_iUnion.1 hpL
        refine mem_iUnion.2 ⟨n + 2, ⟨q, ⟨p, hpn, e.apply_symm_apply q⟩, rfl⟩⟩
  have hsub := IsPreconnected.subsingleton_setOf_inter_nonempty hH_closed hH_disj
    isPreconnected_Icc isCompact_Icc hH_cov
  have h0 : 0 ∈ {k : ℕ | (Icc r s ∩ H k).Nonempty} := ⟨r, ⟨le_rfl, hrs.le⟩, rfl⟩
  have h1 : 1 ∈ {k : ℕ | (Icc r s ∩ H k).Nonempty} := ⟨s, ⟨hrs.le, le_rfl⟩, rfl⟩
  exact absurd (hsub h0 h1) (by decide)

/-! ### Subcontinua of the closed topologist's sine curve -/

private theorem sin_inv_monotone_interval (b ε y₁ y₂ : ℝ) (hb : 0 < b) (hε : 0 < ε)
    (hy₁ : -1 ≤ y₁) (hy₂ : y₂ ≤ 1) (hy₁₂ : y₁ ≤ y₂) :
    ∃ u₁ u₂ : ℝ, 0 < u₁ ∧ u₁ ≤ u₂ ∧ u₂ < min b ε ∧
      sin u₁⁻¹ = y₁ ∧ sin u₂⁻¹ = y₂ ∧
      ∀ u ∈ Icc u₁ u₂, sin u⁻¹ ∈ Icc y₁ y₂ := by
  have hm : 0 < min b ε := lt_min hb hε
  obtain ⟨n, hn⟩ := exists_nat_gt ((min b ε)⁻¹ / (2 * π))
  have hpi : 0 < π := Real.pi_pos
  have hdenom_pos : 0 < 2 * π * (n : ℝ) + π / 2 := by positivity
  have hlt1 : (2 * π * (n : ℝ) + π / 2)⁻¹ < min b ε := by
    rw [inv_lt_comm₀ hdenom_pos hm]
    have : (min b ε)⁻¹ < 2 * π * (n : ℝ) := by
      have h2pi : 0 < 2 * π := by positivity
      calc (min b ε)⁻¹ = (min b ε)⁻¹ / (2 * π) * (2 * π) := (div_mul_cancel₀ _ h2pi.ne').symm
        _ < (n : ℝ) * (2 * π) := by nlinarith
        _ = 2 * π * (n : ℝ) := by ring
    linarith
  let θ₁ : ℝ := 2 * π * (n : ℝ) + π - arcsin y₂
  let θ₂ : ℝ := 2 * π * (n : ℝ) + π - arcsin y₁
  have harc1_lo : -(π / 2) ≤ arcsin y₁ := (arcsin_mem_Icc y₁).1
  have harc2_hi : arcsin y₂ ≤ π / 2 := (arcsin_mem_Icc y₂).2
  have harc_le : arcsin y₁ ≤ arcsin y₂ := arcsin_le_arcsin hy₁₂
  have hθ1_ge : 2 * π * (n : ℝ) + π / 2 ≤ θ₁ := by dsimp [θ₁]; linarith
  have hθ1_le_θ2 : θ₁ ≤ θ₂ := by dsimp [θ₁, θ₂]; linarith
  have hθ1_pos : 0 < θ₁ := lt_of_lt_of_le hdenom_pos hθ1_ge
  have hθ2_pos : 0 < θ₂ := lt_of_lt_of_le hθ1_pos hθ1_le_θ2
  refine ⟨θ₂⁻¹, θ₁⁻¹, inv_pos.2 hθ2_pos, inv_anti₀ hθ1_pos hθ1_le_θ2,
    lt_of_le_of_lt (inv_anti₀ hdenom_pos hθ1_ge) hlt1, ?_, ?_, ?_⟩
  · rw [inv_inv]
    dsimp [θ₂]
    rw [show 2 * π * (n : ℝ) + π - arcsin y₁ = (π - arcsin y₁) + (n : ℝ) * (2 * π) by ring,
      sin_add_nat_mul_two_pi, sin_pi_sub, sin_arcsin hy₁ (hy₁₂.trans hy₂)]
  · rw [inv_inv]
    dsimp [θ₁]
    rw [show 2 * π * (n : ℝ) + π - arcsin y₂ = (π - arcsin y₂) + (n : ℝ) * (2 * π) by ring,
      sin_add_nat_mul_two_pi, sin_pi_sub, sin_arcsin (hy₁.trans hy₁₂) hy₂]
  · intro u hu
    have hu_pos : 0 < u := lt_of_lt_of_le (inv_pos.2 hθ2_pos) hu.1
    have hinv_lo : θ₁ ≤ u⁻¹ := by
      have := inv_anti₀ hu_pos hu.2
      rwa [inv_inv] at this
    have hinv_hi : u⁻¹ ≤ θ₂ := by
      have := inv_anti₀ (inv_pos.2 hθ2_pos) hu.1
      rwa [inv_inv] at this
    set α : ℝ := 2 * π * (n : ℝ) + π - u⁻¹
    have hα_lo : arcsin y₁ ≤ α := by dsimp [α, θ₂] at hinv_hi ⊢; linarith
    have hα_hi : α ≤ arcsin y₂ := by dsimp [α, θ₁] at hinv_lo ⊢; linarith
    have hsin_eq : sin u⁻¹ = sin α := by
      have heq : u⁻¹ = (π - α) + (n : ℝ) * (2 * π) := by dsimp [α]; ring
      rw [heq, sin_add_nat_mul_two_pi, sin_pi_sub]
    rw [hsin_eq]
    have h1 : sin (arcsin y₁) ≤ sin α :=
      sin_le_sin_of_le_of_le_pi_div_two harc1_lo (hα_hi.trans harc2_hi) hα_lo
    have h2 : sin α ≤ sin (arcsin y₂) :=
      sin_le_sin_of_le_of_le_pi_div_two (harc1_lo.trans hα_lo) harc2_hi hα_hi
    rw [sin_arcsin hy₁ (hy₁₂.trans hy₂)] at h1
    rw [sin_arcsin (hy₁.trans hy₁₂) hy₂] at h2
    exact ⟨h1, h2⟩

/-- Helper for `isLocalSeparatingPoint_tail_iff`: if `p` has `fst = 0` or `fst = b` and its
component in `U` meets the graph (`fst > 0`), then `p` cannot separate two points of that
component in `U \ {p}`. -/
private theorem not_sep_tail_of_pos_in_K {b : ℝ} (hb0 : 0 < b)
    {C : Set X} (hC_mem : ∀ q : X, q ∈ C ↔ (q : ℝ × ℝ).1 ≤ b)
    {p x y : ↥C} {U A B : Set ↥C}
    (hx : x ∈ connectedComponentIn U p) (hy : y ∈ connectedComponentIn U p)
    (hAB : AreMutuallySeparated A B) (hEq : A ∪ B = U \ {p})
    (hxA : x ∈ A) (hyB : y ∈ B)
    (hp_end : (p.val : ℝ × ℝ).1 = 0 ∨ (p.val : ℝ × ℝ).1 = b)
    (hpos : ∃ s ∈ connectedComponentIn U p, 0 < (s.val : ℝ × ℝ).1) : False := by
  have hxne : x ≠ p := fun h ↦ (hEq ▸ Or.inl hxA : x ∈ U \ {p}).2 h
  have hyne : y ≠ p := fun h ↦ (hEq ▸ Or.inr hyB : y ∈ U \ {p}).2 h
  have hK_conn : IsPreconnected (connectedComponentIn U p) :=
    isPreconnected_connectedComponentIn
  have hK_sub : connectedComponentIn U p \ {p} ⊆ A ∪ B := by
    rw [hEq]; exact sdiff_subset_sdiff_left (connectedComponentIn_subset U p)
  obtain ⟨s, hsK, hs_pos⟩ := hpos
  let S : Set ↥C := {q ∈ connectedComponentIn U p | 0 < (q.val : ℝ × ℝ).1 ∧ q ≠ p}
  have hK_fst : IsPreconnected ((fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' connectedComponentIn U p) :=
    hK_conn.image _
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)).continuousOn
  have hS_fst_eq : (fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' S =
      ((fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' connectedComponentIn U p) ∩
        (Ioi 0 \ {(p.val : ℝ × ℝ).1}) := by
    ext t
    constructor
    · rintro ⟨q, ⟨hqK, hq_pos, hq_ne⟩, rfl⟩
      refine ⟨⟨q, hqK, rfl⟩, hq_pos, ?_⟩
      intro hqt
      change (q.val : ℝ × ℝ).1 = (p.val : ℝ × ℝ).1 at hqt
      apply hq_ne
      apply Subtype.ext; apply Subtype.ext
      have hq_g := ClosedTopologistsSineCurve.mem_graph_of_pos q.val.property hq_pos
      have hp_pos : 0 < (p.val : ℝ × ℝ).1 := hqt ▸ hq_pos
      have hp_g := ClosedTopologistsSineCurve.mem_graph_of_pos p.val.property hp_pos
      exact Prod.ext hqt (by rw [(of_mem_graph hq_g).2, (of_mem_graph hp_g).2, hqt])
    · rintro ⟨⟨q, hqK, rfl⟩, hq_pos, hq_ne⟩
      exact ⟨q, ⟨hqK, hq_pos, fun h ↦ hq_ne (congrArg (fun r : ↥C ↦ (r.val : ℝ × ℝ).1) h)⟩, rfl⟩
  have hS_fst_conn : IsPreconnected ((fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' S) := by
    rw [hS_fst_eq]
    intro u v hu hv huv ⟨z1, ⟨hz1K, hz1_pos, hz1_ne⟩, hz1u⟩ ⟨z2, ⟨hz2K, hz2_pos, hz2_ne⟩, hz2v⟩
    have hminK : min z1 z2 ∈ (fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' connectedComponentIn U p := by
      rcases min_choice z1 z2 with h | h <;> rw [h]
      · exact hz1K
      · exact hz2K
    have hmaxK : max z1 z2 ∈ (fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' connectedComponentIn U p := by
      rcases max_choice z1 z2 with h | h <;> rw [h]
      · exact hz1K
      · exact hz2K
    have hIcc_sub : Icc (min z1 z2) (max z1 z2) ⊆
        ((fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' connectedComponentIn U p) ∩
          (Ioi 0 \ {(p.val : ℝ × ℝ).1}) := by
      intro t ht
      refine ⟨hK_fst.Icc_subset hminK hmaxK ht, lt_of_lt_of_le (lt_min hz1_pos hz2_pos) ht.1, ?_⟩
      rcases hp_end with hp0 | hpb
      · rw [hp0]; exact ne_of_gt (lt_of_lt_of_le (lt_min hz1_pos hz2_pos) ht.1)
      · rw [hpb]
        have hz1_lt : z1 < b := by
          obtain ⟨q, -, rfl⟩ := hz1K
          exact lt_of_le_of_ne ((hC_mem q.val).1 q.property) (hpb ▸ hz1_ne)
        have hz2_lt : z2 < b := by
          obtain ⟨q, -, rfl⟩ := hz2K
          exact lt_of_le_of_ne ((hC_mem q.val).1 q.property) (hpb ▸ hz2_ne)
        exact ne_of_lt (lt_of_le_of_lt ht.2 (max_lt hz1_lt hz2_lt))
    obtain ⟨t, ht, htu, htv⟩ := isPreconnected_Icc u v hu hv (hIcc_sub.trans huv)
      ⟨z1, ⟨min_le_left _ _, le_max_left _ _⟩, hz1u⟩
      ⟨z2, ⟨min_le_right _ _, le_max_right _ _⟩, hz2v⟩
    exact ⟨t, hIcc_sub ht, htu, htv⟩
  have hS_conn : IsPreconnected S := by
    let φ : ℝ → ℝ × ℝ := fun t ↦ (t, sin t⁻¹)
    have hφ_cont : ContinuousOn φ ((fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' S) := by
      refine continuousOn_id.prodMk (continuous_sin.comp_continuousOn
        (continuousOn_inv₀.mono ?_))
      rintro t ⟨q, ⟨-, hq_pos, -⟩, rfl⟩
      exact hq_pos.ne'
    have hS_img_eq : ((Subtype.val : X → ℝ × ℝ) ∘ (Subtype.val : ↥C → X)) '' S =
        φ '' ((fun q : ↥C ↦ (q.val : ℝ × ℝ).1) '' S) := by
      ext r
      constructor
      · rintro ⟨q, hqS, rfl⟩
        have hqg := ClosedTopologistsSineCurve.mem_graph_of_pos q.val.property hqS.2.1
        exact ⟨(q.val : ℝ × ℝ).1, ⟨q, hqS, rfl⟩, Prod.ext rfl (of_mem_graph hqg).2.symm⟩
      · rintro ⟨t, ⟨q, hqS, rfl⟩, rfl⟩
        have hqg := ClosedTopologistsSineCurve.mem_graph_of_pos q.val.property hqS.2.1
        exact ⟨q, hqS, Prod.ext rfl (of_mem_graph hqg).2⟩
    have hind : IsInducing ((Subtype.val : X → ℝ × ℝ) ∘ (Subtype.val : ↥C → X)) :=
      IsInducing.subtypeVal.comp IsInducing.subtypeVal
    exact hind.isPreconnected_image.1 (hS_img_eq ▸ hS_fst_conn.image φ hφ_cont)
  have hK_sub_clS : connectedComponentIn U p \ {p} ⊆ closure S := by
    intro q ⟨hqK, hq_ne⟩
    rcases (ClosedTopologistsSineCurve.fst_nonneg q.val.property).eq_or_lt with hq0 | hq_pos
    · have h0_mem : (0 : ℝ) ∈ (fun r : ↥C ↦ (r.val : ℝ × ℝ).1) '' connectedComponentIn U p :=
        ⟨q, hqK, hq0.symm⟩
      have hs_mem : (s.val : ℝ × ℝ).1 ∈
          (fun r : ↥C ↦ (r.val : ℝ × ℝ).1) '' connectedComponentIn U p :=
        ⟨s, hsK, rfl⟩
      rw [Metric.mem_closure_iff]
      intro δ hδ
      have hq2 : (q.val : ℝ × ℝ).2 ∈ Icc (-1 : ℝ) 1 := by
        rcases q.val.property with hg | hl
        · exact ((of_mem_graph hg).1.1.ne' hq0.symm).elim
        · exact hl.2
      have hm : 0 < min (δ / 2) (min (s.val : ℝ × ℝ).1 (b / 2)) :=
        lt_min (half_pos hδ) (lt_min hs_pos (half_pos hb0))
      obtain ⟨t, ht, hsin⟩ := exists_mem_Ioc_sin_inv_eq hq2 hm
      have ht_le_s : t ≤ (s.val : ℝ × ℝ).1 :=
        ht.2.trans ((min_le_right _ _).trans (min_le_left _ _))
      have ht_lt_b : t < b :=
        lt_of_le_of_lt (ht.2.trans ((min_le_right _ _).trans (min_le_right _ _)))
          (half_lt_self hb0)
      obtain ⟨r, hrK, hrt⟩ := hK_fst.Icc_subset h0_mem hs_mem ⟨ht.1.le, ht_le_s⟩
      change (r.val : ℝ × ℝ).1 = t at hrt
      have hr_pos : 0 < (r.val : ℝ × ℝ).1 := hrt.symm ▸ ht.1
      have hr_g := ClosedTopologistsSineCurve.mem_graph_of_pos r.val.property hr_pos
      have hr_ne_p : r ≠ p := by
        intro h
        have h1 : t = (p.val : ℝ × ℝ).1 :=
          hrt.symm.trans (congrArg (fun z : ↥C ↦ (z.val : ℝ × ℝ).1) h)
        rcases hp_end with hp0 | hpb
        · exact ht.1.ne' (h1.trans hp0)
        · exact ht_lt_b.ne (h1.trans hpb)
      refine ⟨r, ⟨hrK, hr_pos, hr_ne_p⟩, ?_⟩
      change dist (q.val : ℝ × ℝ) (r.val : ℝ × ℝ) < δ
      have hr2 : (r.val : ℝ × ℝ).2 = (q.val : ℝ × ℝ).2 := by
        rw [(of_mem_graph hr_g).2, hrt, hsin]
      rw [Prod.dist_eq, ← hq0, hrt, hr2, dist_self, Real.dist_eq, zero_sub, abs_neg,
        abs_of_pos ht.1]
      exact max_lt (lt_of_le_of_lt (ht.2.trans (min_le_left _ _)) (half_lt_self hδ)) hδ
    · exact subset_closure ⟨hqK, hq_pos, hq_ne⟩
  have hdiff_conn : IsPreconnected (connectedComponentIn U p \ {p}) :=
    hS_conn.subset_closure (fun _ ⟨hqK, _, hq_ne⟩ ↦ ⟨hqK, hq_ne⟩) hK_sub_clS
  exact not_inter_both_of_isPreconnected hdiff_conn hAB hK_sub
    ⟨x, ⟨hx, hxne⟩, hxA⟩ ⟨y, ⟨hy, hyne⟩, hyB⟩

/-- In the subcontinuum `C = {p ∈ X | p.1 ≤ b}` (with `0 < b ≤ 1`), the local separating points are
precisely the graph points with `0 < x < b`. -/
private theorem isLocalSeparatingPoint_tail_iff {b : ℝ} (hb0 : 0 < b) (hb1 : b ≤ 1)
    {C : Set X} (hC_mem : ∀ q : X, q ∈ C ↔ (q : ℝ × ℝ).1 ≤ b) (p : ↥C) :
    IsLocalSeparatingPoint p ↔ 0 < (p.val : ℝ × ℝ).1 ∧ (p.val : ℝ × ℝ).1 < b := by
  have hp_le : (p.val : ℝ × ℝ).1 ≤ b := (hC_mem p.val).1 p.property
  have hp_nonneg : 0 ≤ (p.val : ℝ × ℝ).1 := ClosedTopologistsSineCurve.fst_nonneg p.val.property
  constructor
  · rintro ⟨U, A, B, x, y, hU, hpU, hx, hy, hAB, hEq, hxA, hyB⟩
    have hK_conn : IsPreconnected (connectedComponentIn U p) :=
      isPreconnected_connectedComponentIn
    refine ⟨lt_of_le_of_ne hp_nonneg ?_, lt_of_le_of_ne hp_le ?_⟩
    · intro hp0
      by_cases hpos : ∃ s ∈ connectedComponentIn U p, 0 < (s.val : ℝ × ℝ).1
      · exact not_sep_tail_of_pos_in_K hb0 hC_mem hx hy hAB hEq hxA hyB (Or.inl hp0.symm) hpos
      · push Not at hpos
        have hK_zero : ∀ q ∈ connectedComponentIn U p, (q.val : ℝ × ℝ).1 = 0 := fun q hq ↦
          le_antisymm (hpos q hq) (ClosedTopologistsSineCurve.fst_nonneg q.val.property)
        suffices hgen : ∀ (A' B' : Set ↥C) (x' y' : ↥C),
            AreMutuallySeparated A' B' → A' ∪ B' = U \ {p} →
            x' ∈ connectedComponentIn U p → y' ∈ connectedComponentIn U p →
            x' ∈ A' → y' ∈ B' → (x'.val : ℝ × ℝ).2 ≤ (y'.val : ℝ × ℝ).2 → False by
          rcases le_total (x.val : ℝ × ℝ).2 (y.val : ℝ × ℝ).2 with hxy | hyx
          · exact hgen A B x y hAB hEq hx hy hxA hyB hxy
          · exact hgen B A y x ⟨hAB.2.symm, hAB.1.symm⟩ (union_comm B A ▸ hEq) hy hx hyB hxA hyx
        intro A' B' x' y' hAB' hEq' hx' hy' hx'A' hy'B' hxy_le
        have hx'0 : (x'.val : ℝ × ℝ).1 = 0 := hK_zero x' hx'
        have hy'0 : (y'.val : ℝ × ℝ).1 = 0 := hK_zero y' hy'
        have hx'2 : (x'.val : ℝ × ℝ).2 ∈ Icc (-1 : ℝ) 1 := by
          rcases x'.val.property with hg | hl
          · exact ((of_mem_graph hg).1.1.ne' hx'0).elim
          · exact hl.2
        have hy'2 : (y'.val : ℝ × ℝ).2 ∈ Icc (-1 : ℝ) 1 := by
          rcases y'.val.property with hg | hl
          · exact ((of_mem_graph hg).1.1.ne' hy'0).elim
          · exact hl.2
        have hK_snd :
            IsPreconnected ((fun q : ↥C ↦ (q.val : ℝ × ℝ).2) '' connectedComponentIn U p) :=
          hK_conn.image _
            (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)).continuousOn
        have hseg_sub_U : ∀ t (ht : t ∈ Icc (x'.val : ℝ × ℝ).2 (y'.val : ℝ × ℝ).2),
            (⟨⟨(0, t), Or.inr ⟨rfl, hx'2.1.trans ht.1, ht.2.trans hy'2.2⟩⟩,
              (hC_mem _).2 hb0.le⟩ : ↥C) ∈ U := by
          intro t ht
          obtain ⟨q, hqK, hqt⟩ := hK_snd.Icc_subset ⟨x', hx', rfl⟩ ⟨y', hy', rfl⟩ ht
          have hqeq : q = ⟨⟨(0, t), Or.inr ⟨rfl, hx'2.1.trans ht.1, ht.2.trans hy'2.2⟩⟩,
              (hC_mem _).2 hb0.le⟩ := by
            apply Subtype.ext; apply Subtype.ext
            exact Prod.ext (hK_zero q hqK) hqt
          exact hqeq ▸ connectedComponentIn_subset U p hqK
        have htube : ∃ δ : ℝ, 0 < δ ∧
            ∀ q : ↥C, (q.val : ℝ × ℝ).1 < δ →
              (q.val : ℝ × ℝ).2 ∈ Icc (x'.val : ℝ × ℝ).2 (y'.val : ℝ × ℝ).2 → q ∈ U := by
          have hball : ∀ t ∈ Icc (x'.val : ℝ × ℝ).2 (y'.val : ℝ × ℝ).2,
              ∃ r : ℝ, 0 < r ∧ ∀ q : ↥C,
                |(q.val : ℝ × ℝ).1| < r → |(q.val : ℝ × ℝ).2 - t| < r → q ∈ U := fun t ht ↦ by
            obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 hU _ (hseg_sub_U t ht)
            refine ⟨r, hr, fun q h1 h2 ↦ hsub ?_⟩
            change dist (q.val : ℝ × ℝ) (0, t) < r
            rw [Prod.dist_eq, Real.dist_eq, sub_zero, Real.dist_eq]
            exact max_lt h1 h2
          choose r hr_pos hr_sub using hball
          let r' : ℝ → ℝ := fun t ↦
            if ht : t ∈ Icc (x'.val : ℝ × ℝ).2 (y'.val : ℝ × ℝ).2 then r t ht else 1
          have hr'_pos : ∀ t : ℝ, 0 < r' t := fun t ↦ by
            dsimp [r']; split_ifs with ht <;> [exact hr_pos t ht; exact one_pos]
          obtain ⟨s_fin, hs_sub, hs_cov⟩ := isCompact_Icc.elim_nhds_subcover
            (fun t : ℝ ↦ Metric.ball t (r' t)) (fun t _ ↦ Metric.ball_mem_nhds t (hr'_pos t))
          have hfin_nonempty : s_fin.Nonempty := by
            by_contra h
            have : (x'.val : ℝ × ℝ).2 ∈ ⋃ t ∈ s_fin, Metric.ball t (r' t) := hs_cov ⟨le_rfl, hxy_le⟩
            simp [Finset.not_nonempty_iff_eq_empty.1 h] at this
          refine ⟨s_fin.inf' hfin_nonempty r',
            (Finset.lt_inf'_iff hfin_nonempty).2 fun t _ ↦ hr'_pos t, fun q hq1 hq2 ↦ ?_⟩
          obtain ⟨t, ht_mem, hqt⟩ := mem_iUnion₂.1 (hs_cov hq2)
          have ht_icc : t ∈ Icc (x'.val : ℝ × ℝ).2 (y'.val : ℝ × ℝ).2 := hs_sub t ht_mem
          have hr'_eq : r' t = r t ht_icc := dite_eq_left ht_icc
          refine hr_sub t ht_icc q ?_
            (by rw [← hr'_eq]; simpa [Metric.mem_ball, Real.dist_eq] using hqt)
          rw [abs_of_nonneg (ClosedTopologistsSineCurve.fst_nonneg q.val.property)]
          exact lt_of_lt_of_le hq1 (hr'_eq ▸ Finset.inf'_le r' ht_mem)
        obtain ⟨δ, hδ, htube_sub⟩ := htube
        have hA'_open : IsOpen A' :=
          isOpen_of_mutuallySeparated_union (hU.sdiff isClosed_singleton) hAB' hEq'
        have hB'_open : IsOpen B' :=
          isOpen_of_mutuallySeparated_union (hU.sdiff isClosed_singleton)
            ⟨hAB'.2.symm, hAB'.1.symm⟩ (union_comm B' A' ▸ hEq')
        obtain ⟨ε1, hε1, hballA⟩ := Metric.isOpen_iff.1 hA'_open x' hx'A'
        obtain ⟨ε2, hε2, hballB⟩ := Metric.isOpen_iff.1 hB'_open y' hy'B'
        let ε := min δ (min ε1 ε2)
        have hε : 0 < ε := lt_min hδ (lt_min hε1 hε2)
        obtain ⟨u₁, u₂, hu₁_pos, hu₁₂, hu₂_lt, hsin1, hsin2, hsin_mem⟩ :=
          sin_inv_monotone_interval b ε (x'.val : ℝ × ℝ).2 (y'.val : ℝ × ℝ).2
            hb0 hε hx'2.1 hy'2.2 hxy_le
        let γ : Icc u₁ u₂ → ↥C := fun u ↦
          ⟨⟨(u.val, sin u.val⁻¹), Or.inl (mk_mem_graph
            ⟨lt_of_lt_of_le hu₁_pos u.property.1,
              (u.property.2.trans_lt (hu₂_lt.trans_le (min_le_left _ _))).le.trans hb1⟩)⟩,
            (hC_mem _).2 (u.property.2.trans_lt (hu₂_lt.trans_le (min_le_left _ _))).le⟩
        have hγ_cont : Continuous γ := by
          refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
          have hne0 : ∀ u : Icc u₁ u₂, (u : ℝ) ≠ 0 :=
            fun u ↦ (lt_of_lt_of_le hu₁_pos u.property.1).ne'
          exact continuous_subtypeVal.prodMk (continuous_sin.comp (continuous_subtypeVal.inv₀ hne0))
        have hIcc_conn : ConnectedSpace (Icc u₁ u₂) :=
          isConnected_iff_connectedSpace.1 (isConnected_Icc hu₁₂)
        have hγ_conn : IsPreconnected (range γ) := isPreconnected_range hγ_cont
        have hγ_sub : range γ ⊆ A' ∪ B' := by
          rw [hEq']
          rintro _ ⟨u, rfl⟩
          refine ⟨htube_sub (γ u) ?_ (hsin_mem u.val u.property), ?_⟩
          · exact lt_of_le_of_lt u.property.2
              (lt_of_lt_of_le hu₂_lt ((min_le_right _ _).trans (min_le_left _ _)))
          · intro hEqp
            have h1 : u.val = (p.val : ℝ × ℝ).1 := congrArg (fun z : ↥C ↦ (z.val : ℝ × ℝ).1) hEqp
            exact (lt_of_lt_of_le hu₁_pos u.property.1).ne' (h1.trans hp0.symm)
        have hγ_A : γ ⟨u₁, le_rfl, hu₁₂⟩ ∈ A' := by
          apply hballA
          change dist (u₁, sin u₁⁻¹) (x'.val : ℝ × ℝ) < ε1
          rw [Prod.dist_eq, hx'0, hsin1, dist_self, Real.dist_eq, sub_zero, abs_of_pos hu₁_pos]
          exact max_lt (lt_of_le_of_lt hu₁₂ (lt_of_lt_of_le hu₂_lt
            ((min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))))) hε1
        have hγ_B : γ ⟨u₂, hu₁₂, le_rfl⟩ ∈ B' := by
          apply hballB
          change dist (u₂, sin u₂⁻¹) (y'.val : ℝ × ℝ) < ε2
          rw [Prod.dist_eq, hy'0, hsin2, dist_self, Real.dist_eq, sub_zero,
            abs_of_pos (lt_of_lt_of_le hu₁_pos hu₁₂)]
          exact max_lt (lt_of_lt_of_le hu₂_lt
            ((min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _)))) hε2
        exact not_inter_both_of_isPreconnected hγ_conn hAB' hγ_sub
          ⟨_, ⟨⟨u₁, le_rfl, hu₁₂⟩, rfl⟩, hγ_A⟩ ⟨_, ⟨⟨u₂, hu₁₂, le_rfl⟩, rfl⟩, hγ_B⟩
    · intro hpb
      exact not_sep_tail_of_pos_in_K hb0 hC_mem hx hy hAB hEq hxA hyB (Or.inr hpb)
        ⟨p, mem_connectedComponentIn hpU, hpb ▸ hb0⟩
  · rintro ⟨hp0, hpb⟩
    let U : Set ↥C := {q | 0 < (q.val : ℝ × ℝ).1}
    let A : Set ↥C := {q ∈ U | (q.val : ℝ × ℝ).1 < (p.val : ℝ × ℝ).1}
    let B : Set ↥C := {q ∈ U | (p.val : ℝ × ℝ).1 < (q.val : ℝ × ℝ).1}
    have hU_open : IsOpen U := isOpen_lt continuous_const
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
    have hU_conn : IsPreconnected U := by
      let g : Ioc 0 b → ↥C := fun t ↦
        ⟨⟨(t.val, sin t.val⁻¹), Or.inl (mk_mem_graph ⟨t.property.1, t.property.2.trans hb1⟩)⟩,
          (hC_mem _).2 t.property.2⟩
      have hg_cont : Continuous g := by
        refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
        exact continuous_subtypeVal.prodMk (continuous_sin.comp
          (continuous_subtypeVal.inv₀ fun t ↦ t.property.1.ne'))
      have hrange : range g = U := by
        ext q
        constructor
        · rintro ⟨t, rfl⟩; exact t.property.1
        · intro hq
          have hq_le : (q.val : ℝ × ℝ).1 ≤ b := (hC_mem q.val).1 q.property
          refine ⟨⟨(q.val : ℝ × ℝ).1, hq, hq_le⟩, ?_⟩
          apply Subtype.ext; apply Subtype.ext
          have hqg := ClosedTopologistsSineCurve.mem_graph_of_pos q.val.property hq
          exact Prod.ext rfl (of_mem_graph hqg).2.symm
      have hIoc_conn : ConnectedSpace (Ioc 0 b) :=
        isConnected_iff_connectedSpace.1 (isConnected_Ioc hb0)
      rw [← hrange]
      exact isPreconnected_range hg_cont
    let hx_pt : ↥C :=
      ⟨⟨((p.val : ℝ × ℝ).1 / 2, sin ((p.val : ℝ × ℝ).1 / 2)⁻¹),
        Or.inl (mk_mem_graph ⟨half_pos hp0, ((half_lt_self hp0).le.trans hp_le).trans hb1⟩)⟩,
        (hC_mem _).2 ((half_lt_self hp0).le.trans hp_le)⟩
    let hy_pt : ↥C :=
      ⟨⟨(b, sin b⁻¹), Or.inl (mk_mem_graph ⟨hb0, hb1⟩)⟩, (hC_mem _).2 le_rfl⟩
    have hA_cl : closure A ⊆ {q : ↥C | (q.val : ℝ × ℝ).1 ≤ (p.val : ℝ × ℝ).1} :=
      closure_minimal (fun _ hq ↦ le_of_lt hq.2)
        (isClosed_le (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
          continuous_const)
    have hB_cl : closure B ⊆ {q : ↥C | (p.val : ℝ × ℝ).1 ≤ (q.val : ℝ × ℝ).1} :=
      closure_minimal (fun _ hq ↦ le_of_lt hq.2)
        (isClosed_le continuous_const
          (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    refine ⟨U, A, B, hx_pt, hy_pt, hU_open, hp0, ?_, ?_, ⟨?_, ?_⟩, ?_,
      ⟨half_pos hp0, half_lt_self hp0⟩, ⟨hb0, hpb⟩⟩
    · exact hU_conn.subset_connectedComponentIn hp0 (Subset.refl U) (half_pos hp0)
    · exact hU_conn.subset_connectedComponentIn hp0 (Subset.refl U) hb0
    · exact Set.disjoint_left.2 fun _ hqA hqB ↦ not_lt_of_ge (hA_cl hqA) hqB.2
    · exact Set.disjoint_left.2 fun _ hqA hqB ↦ not_lt_of_ge (hB_cl hqB) hqA.2
    · ext q
      simp only [A, B, U, mem_union, mem_ofPred_eq, Set.mem_sdiff]
      constructor
      · rintro (⟨hq0, hlt⟩ | ⟨hq0, hgt⟩)
        · exact ⟨hq0, fun h ↦ hlt.ne (congrArg (fun z : ↥C ↦ (z.val : ℝ × ℝ).1) h)⟩
        · exact ⟨hq0, fun h ↦ hgt.ne' (congrArg (fun z : ↥C ↦ (z.val : ℝ × ℝ).1) h)⟩
      · rintro ⟨hq0, hqne⟩
        have hne1 : (q.val : ℝ × ℝ).1 ≠ (p.val : ℝ × ℝ).1 := fun h ↦ by
          apply hqne; apply Subtype.ext; apply Subtype.ext
          have hqg := ClosedTopologistsSineCurve.mem_graph_of_pos q.val.property hq0
          have hpg := ClosedTopologistsSineCurve.mem_graph_of_pos p.val.property hp0
          exact Prod.ext h (by rw [(of_mem_graph hqg).2, (of_mem_graph hpg).2, h])
        rcases lt_or_gt_of_ne hne1 with h | h
        · exact Or.inl ⟨hq0, h⟩
        · exact Or.inr ⟨hq0, h⟩

/-- For every nontrivial subcontinuum `C` of the closed topologist's sine curve, the set of local
separating points of `C` is homeomorphic to an open real interval `(r, s)` with `r < s`. -/
private theorem exists_homeo_Ioo_localSeparatingPoints
    (C : Set X) (hCcpt : IsCompact C) (hCconn : IsConnected C) (hCnt : Nontrivial ↥C) :
    ∃ (r s : ℝ), r < s ∧ Nonempty (↥{p : ↥C | IsLocalSeparatingPoint p} ≃ₜ Ioo r s) := by
  let fstX : X → ℝ := fun p ↦ (p : ℝ × ℝ).1
  have hfst_cont : Continuous fstX := continuous_fst.comp continuous_subtypeVal
  let I : Set ℝ := fstX '' C
  have hI_cpt : IsCompact I := hCcpt.image hfst_cont
  have hI_conn : IsConnected I := hCconn.image fstX hfst_cont.continuousOn
  have hI_ne : I.Nonempty := hI_conn.nonempty
  let a : ℝ := sInf I
  let b : ℝ := sSup I
  have ha_mem : a ∈ I := hI_cpt.sInf_mem hI_ne
  have hb_mem : b ∈ I := hI_cpt.sSup_mem hI_ne
  have hI_eq : I = Icc a b := Subset.antisymm
    (fun _ hx ↦ ⟨csInf_le hI_cpt.bddBelow hx, le_csSup hI_cpt.bddAbove hx⟩)
    (hI_conn.Icc_subset ha_mem hb_mem)
  have ha_nonneg : 0 ≤ a := by
    obtain ⟨p, -, hp⟩ := ha_mem
    rw [← hp]
    exact ClosedTopologistsSineCurve.fst_nonneg p.property
  have hb_le_one : b ≤ 1 := by
    obtain ⟨p, -, hp⟩ := hb_mem
    rw [← hp]
    rcases p.property with hg | hl
    · exact (of_mem_graph hg).1.2
    · change (p : ℝ × ℝ).1 ≤ 1
      rw [mem_singleton_iff.1 hl.1]; exact zero_le_one
  have hab_le : a ≤ b := csInf_le hI_cpt.bddBelow hb_mem
  rcases ha_nonneg.eq_or_lt with ha0 | ha_pos
  · rcases hab_le.eq_or_lt with hab_eq | hab_lt
    · -- Case 2: `a = b = 0`, so `C = {0} × [c, d]` with `c < d`.
      have hC_zero : ∀ p ∈ C, (p : ℝ × ℝ).1 = 0 := by
        intro p hp
        have hmem : fstX p ∈ Icc a b := hI_eq ▸ mem_image_of_mem fstX hp
        linarith [hmem.1, hmem.2, ha0, hab_eq]
      let sndX : X → ℝ := fun p ↦ (p : ℝ × ℝ).2
      have hsnd_cont : Continuous sndX := continuous_snd.comp continuous_subtypeVal
      let J : Set ℝ := sndX '' C
      have hJ_cpt : IsCompact J := hCcpt.image hsnd_cont
      have hJ_conn : IsConnected J := hCconn.image sndX hsnd_cont.continuousOn
      let c : ℝ := sInf J
      let d : ℝ := sSup J
      have hc_mem : c ∈ J := hJ_cpt.sInf_mem hJ_conn.nonempty
      have hd_mem : d ∈ J := hJ_cpt.sSup_mem hJ_conn.nonempty
      have hJ_eq : J = Icc c d := Subset.antisymm
        (fun _ hy ↦ ⟨csInf_le hJ_cpt.bddBelow hy, le_csSup hJ_cpt.bddAbove hy⟩)
        (hJ_conn.Icc_subset hc_mem hd_mem)
      have hcd : c < d := by
        obtain ⟨p1, p2, hne⟩ := hCnt.exists_pair_ne
        have hp1 : sndX p1.val ∈ Icc c d := hJ_eq ▸ mem_image_of_mem sndX p1.property
        have hp2 : sndX p2.val ∈ Icc c d := hJ_eq ▸ mem_image_of_mem sndX p2.property
        have hne2 : sndX p1.val ≠ sndX p2.val := fun h ↦ hne <| Subtype.ext <| Subtype.ext <|
          Prod.ext ((hC_zero p1.val p1.property).trans (hC_zero p2.val p2.property).symm) h
        rcases lt_or_gt_of_ne hne2 with h | h <;> linarith [hp1.1, hp1.2, hp2.1, hp2.2]
      have hC_compact : CompactSpace ↥C := isCompact_iff_compactSpace.1 hCcpt
      let e : ↥C ≃ₜ Icc c d := Continuous.homeoOfEquivCompactToT2
        (f :=
          { toFun := fun p ↦ ⟨sndX p.val, hJ_eq ▸ mem_image_of_mem sndX p.property⟩
            invFun := fun y ↦
              have hyJ : y.val ∈ J := hJ_eq.symm ▸ y.property
              have hmemX : ((0 : ℝ), y.val) ∈ closedSineCurve := by
                obtain ⟨p, hpC, hp2⟩ := hyJ
                have : ((0 : ℝ), y.val) = (p : ℝ × ℝ) :=
                  Prod.ext (hC_zero p hpC).symm hp2.symm
                rw [this]; exact p.property
              ⟨⟨(0, y.val), hmemX⟩, by
                obtain ⟨p, hpC, hp2⟩ := hyJ
                have : (⟨(0, y.val), hmemX⟩ : X) = p :=
                  Subtype.ext (Prod.ext (hC_zero p hpC).symm hp2.symm)
                exact this ▸ hpC⟩
            left_inv := fun p ↦ Subtype.ext <| Subtype.ext <|
              Prod.ext (hC_zero p.val p.property).symm rfl
            right_inv := fun _ ↦ Subtype.ext rfl })
        (Continuous.subtype_mk (hsnd_cont.comp continuous_subtypeVal) _)
      refine ⟨c, d, hcd, ⟨?_⟩⟩
      refine
        { toFun := fun p ↦ ⟨(e p.val).val, (isLocalSeparatingPoint_Icc_iff hcd (e p.val)).1
            ((isLocalSeparatingPoint_iff_of_homeomorph e p.val).1 p.property)⟩
          invFun := fun y ↦ ⟨e.symm ⟨y.val, y.property.1.le, y.property.2.le⟩,
            (isLocalSeparatingPoint_iff_of_homeomorph e _).2 <| by
              rw [e.apply_symm_apply]
              exact (isLocalSeparatingPoint_Icc_iff hcd _).2 y.property⟩
          left_inv := fun _ ↦ Subtype.ext (by simp)
          right_inv := fun _ ↦ Subtype.ext (by simp)
          continuous_toFun := Continuous.subtype_mk
            (continuous_subtypeVal.comp (e.continuous.comp continuous_subtypeVal)) _
          continuous_invFun := Continuous.subtype_mk
            (e.symm.continuous.comp (Continuous.subtype_mk continuous_subtypeVal _)) _ }
    · -- Case 3: `a = 0 < b`, so `C = {p : X | p.1 ≤ b}`.
      have hb0 : 0 < b := ha0 ▸ hab_lt
      have hC_mem : ∀ p : X, p ∈ C ↔ (p : ℝ × ℝ).1 ≤ b := by
        intro p
        constructor
        · intro hp
          exact (hI_eq ▸ mem_image_of_mem fstX hp : fstX p ∈ Icc a b).2
        · intro hp_le
          rcases (ClosedTopologistsSineCurve.fst_nonneg p.property).eq_or_lt with hp0 | hp_pos
          · have hC_closed : IsClosed C := hCcpt.isClosed
            refine hC_closed.closure_subset (Metric.mem_closure_iff.2 fun δ hδ ↦ ?_)
            have hp2 : (p : ℝ × ℝ).2 ∈ Icc (-1 : ℝ) 1 := by
              rcases p.property with hg | hl
              · exact ((of_mem_graph hg).1.1.ne' hp0.symm).elim
              · exact hl.2
            obtain ⟨t, ht, hsin⟩ := exists_mem_Ioc_sin_inv_eq hp2 (lt_min (half_pos hδ) hb0)
            have htI : t ∈ I := hI_eq.symm ▸ ⟨ha0 ▸ ht.1.le, ht.2.trans (min_le_right _ _)⟩
            obtain ⟨q, hqC, hqt⟩ := htI
            have hq_pos : 0 < (q : ℝ × ℝ).1 := by simpa [fstX, hqt] using ht.1
            have hqg := ClosedTopologistsSineCurve.mem_graph_of_pos q.property hq_pos
            refine ⟨q, hqC, ?_⟩
            change dist (p : ℝ × ℝ) (q : ℝ × ℝ) < δ
            have hq1 : (q : ℝ × ℝ).1 = t := hqt
            have hq2 : (q : ℝ × ℝ).2 = (p : ℝ × ℝ).2 := by
              rw [(of_mem_graph hqg).2, hq1, hsin]
            rw [Prod.dist_eq, ← hp0, hq1, hq2, dist_self, Real.dist_eq, zero_sub, abs_neg,
              abs_of_pos ht.1]
            exact max_lt (lt_of_le_of_lt (ht.2.trans (min_le_left _ _)) (half_lt_self hδ)) hδ
          · have hpI : (p : ℝ × ℝ).1 ∈ I := hI_eq.symm ▸ ⟨ha0 ▸ hp_pos.le, hp_le⟩
            obtain ⟨q, hqC, hqt⟩ := hpI
            have hq1 : (q : ℝ × ℝ).1 = (p : ℝ × ℝ).1 := hqt
            have hqg := ClosedTopologistsSineCurve.mem_graph_of_pos q.property (hq1 ▸ hp_pos)
            have hpg := ClosedTopologistsSineCurve.mem_graph_of_pos p.property hp_pos
            have : q = p := Subtype.ext <| Prod.ext hq1
              (by rw [(of_mem_graph hqg).2, (of_mem_graph hpg).2, hq1])
            exact this ▸ hqC
      refine ⟨0, b, hb0, ⟨?_⟩⟩
      refine
        { toFun := fun p ↦ ⟨(p.val.val : ℝ × ℝ).1,
            (isLocalSeparatingPoint_tail_iff hb0 hb_le_one hC_mem p.val).1 p.property⟩
          invFun := fun t ↦
            let q : ↥C :=
              ⟨⟨(t.val, sin t.val⁻¹),
                Or.inl (mk_mem_graph ⟨t.property.1, t.property.2.le.trans hb_le_one⟩)⟩,
                (hC_mem _).2 t.property.2.le⟩
            ⟨q, (isLocalSeparatingPoint_tail_iff hb0 hb_le_one hC_mem q).2 t.property⟩
          left_inv := fun p ↦ by
            have hpos :=
              ((isLocalSeparatingPoint_tail_iff hb0 hb_le_one hC_mem p.val).1 p.property).1
            have hpg := ClosedTopologistsSineCurve.mem_graph_of_pos p.val.val.property hpos
            apply Subtype.ext; apply Subtype.ext; apply Subtype.ext
            exact Prod.ext rfl (of_mem_graph hpg).2.symm
          right_inv := fun _ ↦ Subtype.ext rfl
          continuous_toFun := Continuous.subtype_mk
            (hfst_cont.comp (continuous_subtypeVal.comp continuous_subtypeVal)) _
          continuous_invFun := by
            refine Continuous.subtype_mk (Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _) _
            exact continuous_subtypeVal.prodMk (continuous_sin.comp
              (continuous_subtypeVal.inv₀ fun t ↦ t.property.1.ne')) }
  · -- Case 1: `0 < a`, so `a < b` and `C ≃ₜ Icc a b`.
    have hab : a < b := by
      obtain ⟨p1, p2, hne⟩ := hCnt.exists_pair_ne
      have hp1 : fstX p1.val ∈ Icc a b := hI_eq ▸ mem_image_of_mem fstX p1.property
      have hp2 : fstX p2.val ∈ Icc a b := hI_eq ▸ mem_image_of_mem fstX p2.property
      have hne1 : fstX p1.val ≠ fstX p2.val := fun h ↦ by
        apply hne; apply Subtype.ext; apply Subtype.ext
        have h1g :=
          ClosedTopologistsSineCurve.mem_graph_of_pos p1.val.property (lt_of_lt_of_le ha_pos hp1.1)
        have h2g :=
          ClosedTopologistsSineCurve.mem_graph_of_pos p2.val.property (lt_of_lt_of_le ha_pos hp2.1)
        have h12 : (p1.val : ℝ × ℝ).1 = (p2.val : ℝ × ℝ).1 := h
        exact Prod.ext h12 (by rw [(of_mem_graph h1g).2, (of_mem_graph h2g).2, h12])
      rcases lt_or_gt_of_ne hne1 with h | h <;> linarith [hp1.1, hp1.2, hp2.1, hp2.2]
    have hC_compact : CompactSpace ↥C := isCompact_iff_compactSpace.1 hCcpt
    let e : ↥C ≃ₜ Icc a b := Continuous.homeoOfEquivCompactToT2
      (f :=
        { toFun := fun p ↦ ⟨fstX p.val, hI_eq ▸ mem_image_of_mem fstX p.property⟩
          invFun := fun t ↦
            have ht_pos : 0 < t.val := lt_of_lt_of_le ha_pos t.property.1
            have htI : t.val ∈ I := hI_eq.symm ▸ t.property
            have ht_mem : (t.val, sin t.val⁻¹) ∈ closedSineCurve :=
              Or.inl (mk_mem_graph ⟨ht_pos, t.property.2.trans hb_le_one⟩)
            ⟨⟨(t.val, sin t.val⁻¹), ht_mem⟩, by
              obtain ⟨q, hqC, hqt⟩ := htI
              have hq1 : (q : ℝ × ℝ).1 = t.val := hqt
              have hqg := ClosedTopologistsSineCurve.mem_graph_of_pos q.property (hq1 ▸ ht_pos)
              have : (⟨(t.val, sin t.val⁻¹), ht_mem⟩ : X) = q :=
                Subtype.ext (Prod.ext hq1.symm (by rw [(of_mem_graph hqg).2, hq1]))
              exact this ▸ hqC⟩
          left_inv := fun p ↦ by
            have hp_mem : fstX p.val ∈ Icc a b := hI_eq ▸ mem_image_of_mem fstX p.property
            have hp_pos : 0 < fstX p.val := lt_of_lt_of_le ha_pos hp_mem.1
            have hpg := ClosedTopologistsSineCurve.mem_graph_of_pos p.val.property hp_pos
            apply Subtype.ext; apply Subtype.ext
            exact Prod.ext rfl (of_mem_graph hpg).2.symm
          right_inv := fun _ ↦ Subtype.ext rfl })
      (Continuous.subtype_mk (hfst_cont.comp continuous_subtypeVal) _)
    refine ⟨a, b, hab, ⟨?_⟩⟩
    refine
      { toFun := fun p ↦ ⟨(e p.val).val, (isLocalSeparatingPoint_Icc_iff hab (e p.val)).1
          ((isLocalSeparatingPoint_iff_of_homeomorph e p.val).1 p.property)⟩
        invFun := fun y ↦ ⟨e.symm ⟨y.val, y.property.1.le, y.property.2.le⟩,
          (isLocalSeparatingPoint_iff_of_homeomorph e _).2 <| by
            rw [e.apply_symm_apply]
            exact (isLocalSeparatingPoint_Icc_iff hab _).2 y.property⟩
        left_inv := fun _ ↦ Subtype.ext (by simp)
        right_inv := fun _ ↦ Subtype.ext (by simp)
        continuous_toFun := Continuous.subtype_mk
          (continuous_subtypeVal.comp (e.continuous.comp continuous_subtypeVal)) _
        continuous_invFun := Continuous.subtype_mk
          (e.symm.continuous.comp (Continuous.subtype_mk continuous_subtypeVal _)) _ }

/-! ### The closed topologist's sine curve is a non-arcwise-connected metric continuum -/

private theorem isMetricContinuum_X : IsMetricContinuum X := by
  have hnt : Nontrivial X :=
    ⟨ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one, fun h ↦ by
      have := congrArg (fun p : X ↦ (p : ℝ × ℝ).1) h
      norm_num [ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one] at this⟩
  exact ⟨⟨hnt, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

private theorem not_injectivelyPathConnectedSpace_univ_X : ¬ InjectivelyPathConnectedSpace ↥(univ :
    Set X) := by
  intro h
  have hne : (⟨ClosedTopologistsSineCurve.origin, mem_univ _⟩ : ↥(univ : Set X)) ≠
      ⟨ClosedTopologistsSineCurve.one, mem_univ _⟩ := fun heq ↦ by
    have := congrArg (fun p : ↥(univ : Set X) ↦ (p.val : ℝ × ℝ).1) heq
    norm_num [ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one] at this
  obtain ⟨p, -⟩ := h.exists_injective_path _ _ hne
  have hjoined : Joined ClosedTopologistsSineCurve.origin ClosedTopologistsSineCurve.one :=
    ⟨p.map continuous_subtypeVal⟩
  have := (ClosedTopologistsSineCurve.joined_iff _ _).1 hjoined
  norm_num [ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one] at this

/-! ### Main resolution theorems -/

/-- Resolution of `TBE-OP-4205` (Pyrih 2000): the closed topologist's sine curve refutes
Tymchatyn's Problem 68. -/
theorem not_tymchatynConnectedLocalSeparatingPointsArcwiseConnected :
    ¬ TymchatynConnectedLocalSeparatingPointsArcwiseConnected := by
  intro h
  have harc := h X isMetricContinuum_X (fun C hCcpt hCconn hCnt ↦ by
    obtain ⟨r, s, hrs, ⟨e⟩⟩ := exists_homeo_Ioo_localSeparatingPoints C hCcpt hCconn hCnt
    have hIoo : ConnectedSpace (Ioo r s) :=
      isConnected_iff_connectedSpace.1 (isConnected_Ioo hrs)
    have hL : ConnectedSpace ↥{p : ↥C | IsLocalSeparatingPoint p} :=
      e.symm.surjective.connectedSpace e.symm.continuous
    exact isConnected_iff_connectedSpace.2 hL) univ isConnected_univ
  exact not_injectivelyPathConnectedSpace_univ_X inferInstance

/-- Resolution of `TBE-OP-4446` (Pyrih 2000): the closed topologist's sine curve refutes
Tymchatyn's Problem 67. -/
theorem not_tymchatynLocalSeparatingPointsNotCountableClosedUnion :
    ¬ TymchatynLocalSeparatingPointsNotCountableClosedUnion := by
  intro h
  have harc := h X isMetricContinuum_X (fun C hCcpt hCconn hCnt F hF hdisj hcov ↦ by
    have : CompactSpace ↥C := isCompact_iff_compactSpace.1 hCcpt
    obtain ⟨r, s, hrs, ⟨e⟩⟩ := exists_homeo_Ioo_localSeparatingPoints C hCcpt hCconn hCnt
    exact not_countable_closed_union_of_homeo_Ioo hrs e F hF hdisj hcov) univ isConnected_univ
  exact not_injectivelyPathConnectedSpace_univ_X inferInstance

end TopologyByExample.OpenProblems.Solutions.PyrihSineCurveLocalSeparating

end
end _Consolidated_001

-- Source: SobolewskiContinuum/General.lean
section _Consolidated_002

/-!
# Unique arcs: general tools

Model-independent lemmas used to show that a concrete model of the continuum of
M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum without the fixed point
property*, Fund. Math. 228 (2015), 81–86) is uniquely arcwise connected.

A set `S` is `ArcUnique` if any two injective paths in `S` with the same endpoints have the same
range. We prove:

* `arcUnique_union`: gluing two arc-unique sets `T'` and `E` meeting in one point `e`, under a
  local condition saying that a path cannot leave `E \ {e}` or `T' \ {e}` except through `e`;
* `arcUnique_of_injOn`: a set on which a continuous real function is injective is arc-unique;
* `arcUnique_of_stages`, `injectivelyPathConnectedSpace_iUnion_of_monotone`: passage to increasing
unions;
* `isUniquelyArcwiseConnected_of`: the bridge to the catalogue notion;
* `connectedSpace_of_epsMaps`: a compact metric space admitting `ε`-maps onto `[0, 1]` for every
  `ε > 0` is connected (by the library's `HasIntervalMaps.connectedSpace`).

These are standard facts of continuum theory; except for the last, the arguments are the agents'
own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

variable {X : Type*} [TopologicalSpace X]

/-- Injective paths in `S` with the same endpoints have the same range. -/
def ArcUnique (S : Set X) : Prop :=
  ∀ (x y : X) (γ δ : Path x y), Function.Injective γ → Function.Injective δ →
    range γ ⊆ S → range δ ⊆ S → range γ = range δ

/-- A subpath of an injective path between distinct parameters is injective. -/
theorem injective_subpath {a b : X} (γ : Path a b) (hγ : Function.Injective γ) {s t : I}
    (hst : s ≠ t) : Function.Injective (γ.subpath s t) := by
  intro u v h
  change γ (Icc.convexComb s t u) = γ (Icc.convexComb s t v) at h
  have h' := congrArg Subtype.val (hγ h)
  rw [Icc.coe_convexComb, Icc.coe_convexComb] at h'
  have hst' : (t : ℝ) - s ≠ 0 := sub_ne_zero.mpr fun h ↦ hst (Subtype.ext h.symm)
  have : ((u : ℝ) - v) * ((t : ℝ) - s) = 0 := by linear_combination h'
  exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hst'))

/-- The reverse of an injective path is injective. -/
theorem injective_symm {a b : X} (γ : Path a b) (hγ : Function.Injective γ) :
    Function.Injective γ.symm := fun _ _ h ↦
  unitInterval.symm_bijective.injective (hγ h)

section Gluing

variable {A B U : Set X} {e : X}

/-- Gluing data: `A` and `B` meet exactly in `e`, and a path in `A ∪ B` passing through a point
of `A \ {e}` (resp. `B \ {e}`) stays in `A` (resp. `B`) near that parameter. -/
def GlueData (A B : Set X) (e : X) : Prop :=
  A ∩ B = {e} ∧
    (∀ γ : C(I, X), range γ ⊆ A ∪ B → ∀ t, γ t ∈ A \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ A) ∧
    (∀ γ : C(I, X), range γ ⊆ A ∪ B → ∀ t, γ t ∈ B \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ B)

/-- Gluing data is symmetric. -/
theorem GlueData.symm (g : GlueData A B e) : GlueData B A e :=
  ⟨by rw [inter_comm]; exact g.1, fun γ hγ ↦ g.2.2 γ (by rwa [union_comm]),
    fun γ hγ ↦ g.2.1 γ (by rwa [union_comm])⟩

/-- The glued point lies in both sets. -/
theorem GlueData.mem_left (g : GlueData A B e) : e ∈ A :=
  (g.1.symm ▸ mem_singleton e : e ∈ A ∩ B).1

/-- A point of both sets is the glued point. -/
theorem GlueData.eq_of_mem (g : GlueData A B e) {z : X} (ha : z ∈ A) (hb : z ∈ B) : z = e := by
  have : z ∈ A ∩ B := ⟨ha, hb⟩
  rwa [g.1] at this

/-- Under the local condition, the parameters sent into `A \ {e}` form an open set. -/
theorem isOpen_preimage_diff [T1Space X] (γ : C(I, X)) (hγ : range γ ⊆ U)
    (hA : ∀ γ : C(I, X), range γ ⊆ U → ∀ t, γ t ∈ A \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ A) :
    IsOpen (γ ⁻¹' (A \ {e})) := by
  rw [isOpen_iff_mem_nhds]
  intro t ht
  have h2 : ∀ᶠ t' in 𝓝 t, γ t' ≠ e := γ.continuous.continuousAt.eventually_ne ht.2
  exact ((hA γ hγ t ht).and h2).mono fun t' h ↦ ⟨h.1, h.2⟩

/-- A preconnected set of parameters avoiding `e` is sent entirely into `A` or into `B`. -/
theorem GlueData.piece [T1Space X] (g : GlueData A B e)
    (γ : C(I, X)) (hγ : range γ ⊆ A ∪ B) {S : Set I} (hS : IsPreconnected S)
    (he : ∀ t ∈ S, γ t ≠ e) : (∀ t ∈ S, γ t ∈ A) ∨ (∀ t ∈ S, γ t ∈ B) := by
  have hdisj : Disjoint (γ ⁻¹' (A \ {e})) (γ ⁻¹' (B \ {e})) := by
    rw [Set.disjoint_left]
    rintro t ⟨ha, hne⟩ ⟨hb, -⟩
    exact hne (g.eq_of_mem ha hb)
  have hsub : S ⊆ γ ⁻¹' (A \ {e}) ∪ γ ⁻¹' (B \ {e}) := by
    intro t ht
    rcases hγ (mem_range_self t) with h | h
    · exact Or.inl ⟨h, he t ht⟩
    · exact Or.inr ⟨h, he t ht⟩
  rcases hS.subset_or_subset (isOpen_preimage_diff γ hγ g.2.1) (isOpen_preimage_diff γ hγ g.2.2)
    hdisj hsub with h | h
  · exact Or.inl fun t ht ↦ (h ht).1
  · exact Or.inr fun t ht ↦ (h ht).1

variable {x y : X}

/-- Before a parameter sent to `e`, an injective path starting in `A` stays in `A`. -/
theorem GlueData.left_side [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) {c : I} (hc : γ c = e) :
    ∀ t ≤ c, γ t ∈ A := by
  have hne : ∀ t, t ≠ c → γ t ≠ e := fun t ht h ↦ ht (hγ (h.trans hc.symm))
  rcases g.piece γ.toContinuousMap hr isPreconnected_Iio (fun t ht ↦ hne t (ne_of_lt ht))
    with h | h
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht
    · exact hc ▸ g.mem_left
    · exact h t ht
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht'
    · exact hc ▸ g.mem_left
    · have hx0 : γ 0 = e := g.eq_of_mem (by simpa using hx)
        (h 0 (lt_of_le_of_lt unitInterval.nonneg' ht'))
      exact absurd (hγ (hc.trans hx0.symm)) (ne_of_gt (lt_of_le_of_lt unitInterval.nonneg' ht'))

/-- After a parameter sent to `e`, an injective path ending in `A` stays in `A`. -/
theorem GlueData.right_side [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hy : y ∈ A) {c : I} (hc : γ c = e) :
    ∀ t, c ≤ t → γ t ∈ A := by
  have hne : ∀ t, t ≠ c → γ t ≠ e := fun t ht h ↦ ht (hγ (h.trans hc.symm))
  rcases g.piece γ.toContinuousMap hr isPreconnected_Ioi (fun t ht ↦ hne t (ne_of_gt ht))
    with h | h
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht
    · exact hc ▸ g.mem_left
    · exact h t ht
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht'
    · exact hc ▸ g.mem_left
    · have hy1 : γ 1 = e := g.eq_of_mem (by simpa using hy)
        (h 1 (lt_of_lt_of_le ht' unitInterval.le_one'))
      exact absurd (hγ (hc.trans hy1.symm)) (ne_of_lt (lt_of_lt_of_le ht' unitInterval.le_one'))

/-- An injective path in `A ∪ B` with both endpoints in `A` lies in `A`. -/
theorem GlueData.same_side [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ A) :
    range γ ⊆ A := by
  rintro _ ⟨t, rfl⟩
  by_cases hc : ∃ c, γ c = e
  · obtain ⟨c, hc⟩ := hc
    rcases le_total t c with h | h
    · exact g.left_side γ hγ hr hx hc t h
    · exact g.right_side γ hγ hr hy hc t h
  · push Not at hc
    rcases g.piece γ.toContinuousMap hr isPreconnected_univ (fun t _ ↦ hc t) with h | h
    · exact h t trivial
    · exact absurd (g.eq_of_mem (by simpa using hx) (h 0 trivial)) (hc 0)

/-- An injective path in `A ∪ B` from a point of `A` to a point of `B` passes through `e`. -/
theorem GlueData.exists_eq [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ B) : ∃ c, γ c = e := by
  by_contra hno
  push Not at hno
  rcases g.piece γ.toContinuousMap hr isPreconnected_univ (fun t _ ↦ hno t) with h | h
  · exact hno 1 (g.eq_of_mem (h 1 trivial) (by simpa using hy))
  · exact hno 0 (g.eq_of_mem (by simpa using hx) (h 0 trivial))

/-- For an injective path from `A` to `B` through `e` at time `c`, its part in `A` is the image
of `[0, c]`. -/
theorem GlueData.range_inter_eq [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ B) {c : I}
    (hc : γ c = e) : range γ ∩ A = γ '' Icc 0 c := by
  ext z
  constructor
  · rintro ⟨⟨t, rfl⟩, hz⟩
    rcases le_or_gt t c with h | h
    · exact ⟨t, ⟨unitInterval.nonneg', h⟩, rfl⟩
    · have := g.eq_of_mem hz (g.symm.right_side γ hγ (by rwa [union_comm]) hy hc t h.le)
      exact absurd (hγ (this.trans hc.symm)) (ne_of_gt h)
  · rintro ⟨t, ⟨-, ht⟩, rfl⟩
    exact ⟨mem_range_self t, g.left_side γ hγ hr hx hc t ht⟩

/-- Two injective paths in `A ∪ B` from a point of `A` to a point of `B` have the same part in
`A`, when `A` is arc-unique. -/
theorem GlueData.range_inter_eq_range_inter [T1Space X] (g : GlueData A B e) (uA : ArcUnique A)
    (γ δ : Path x y) (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (hrγ : range γ ⊆ A ∪ B) (hrδ : range δ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ B) :
    range γ ∩ A = range δ ∩ A := by
  obtain ⟨c, hc⟩ := g.exists_eq γ hrγ hx hy
  obtain ⟨d, hd⟩ := g.exists_eq δ hrδ hx hy
  rw [g.range_inter_eq γ hγ hrγ hx hy hc, g.range_inter_eq δ hδ hrδ hx hy hd]
  by_cases hxe : x = e
  · have hc0 : c = 0 := hγ (hc.trans (hxe.symm.trans γ.source.symm))
    have hd0 : d = 0 := hδ (hd.trans (hxe.symm.trans δ.source.symm))
    subst hc0 hd0
    simp
  · have hc0 : (0 : I) ≠ c := fun h ↦ hxe (by rw [← hc, ← h, γ.source])
    have hd0 : (0 : I) ≠ d := fun h ↦ hxe (by rw [← hd, ← h, δ.source])
    rw [← γ.range_subpath_of_le 0 c unitInterval.nonneg',
      ← δ.range_subpath_of_le 0 d unitInterval.nonneg']
    have hsub : ∀ {a b : X} (p : Path a b) (s : I), Function.Injective p →
        p s = e → range p ⊆ A ∪ B → a ∈ A → b ∈ B → range (p.subpath 0 s) ⊆ A := by
      intro a b p s hp hs hpr ha hb
      rw [p.range_subpath_of_le 0 s unitInterval.nonneg', image_subset_iff]
      exact fun t ht ↦ g.left_side p hp hpr ha hs t ht.2
    exact uA (γ 0) (γ c) (γ.subpath 0 c) ((δ.subpath 0 d).cast (by simp) (by rw [hc, hd]))
      (injective_subpath γ hγ hc0) (injective_subpath δ hδ hd0)
      (hsub γ c hγ hc hrγ hx hy) (hsub δ d hδ hd hrδ hx hy)

/-- Two injective paths in `A ∪ B` from a point of `A` to a point of `B` have the same range. -/
theorem GlueData.range_eq_of_mixed [T1Space X] (g : GlueData A B e) (uA : ArcUnique A)
    (uB : ArcUnique B) (γ δ : Path x y) (hγ : Function.Injective γ)
    (hδ : Function.Injective δ) (hrγ : range γ ⊆ A ∪ B) (hrδ : range δ ⊆ A ∪ B) (hx : x ∈ A)
    (hy : y ∈ B) : range γ = range δ := by
  have hA := g.range_inter_eq_range_inter uA γ δ hγ hδ hrγ hrδ hx hy
  have hB := g.symm.range_inter_eq_range_inter uB γ.symm δ.symm
    (injective_symm γ hγ) (injective_symm δ hδ)
    (by rwa [Path.symm_range, union_comm]) (by rwa [Path.symm_range, union_comm]) hy hx
  rw [Path.symm_range, Path.symm_range] at hB
  rw [← inter_eq_left.mpr hrγ, ← inter_eq_left.mpr hrδ, inter_union_distrib_left,
    inter_union_distrib_left, hA, hB]

/-- **Gluing lemma.** Two arc-unique sets meeting in a single point `e`, glued so that paths can
pass from one to the other only through `e`, form an arc-unique set. -/
theorem arcUnique_union [T2Space X] {T' E : Set X} {e : X} (hTE : T' ∩ E = {e})
    (hE : ∀ γ : C(I, X), range γ ⊆ T' ∪ E → ∀ t, γ t ∈ E \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ E)
    (hT : ∀ γ : C(I, X), range γ ⊆ T' ∪ E → ∀ t, γ t ∈ T' \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ T')
    (h1 : ArcUnique T') (h2 : ArcUnique E) : ArcUnique (T' ∪ E) := by
  have g : GlueData T' E e := ⟨hTE, hT, hE⟩
  intro x y γ δ hγ hδ hrγ hrδ
  have hx : x ∈ T' ∪ E := hrγ ⟨0, γ.source⟩
  have hy : y ∈ T' ∪ E := hrγ ⟨1, γ.target⟩
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact h1 x y γ δ hγ hδ (g.same_side γ hγ hrγ hx hy) (g.same_side δ hδ hrδ hx hy)
  · exact g.range_eq_of_mixed h1 h2 γ δ hγ hδ hrγ hrδ hx hy
  · exact g.symm.range_eq_of_mixed h2 h1 γ δ hγ hδ (by rwa [union_comm])
      (by rwa [union_comm]) hx hy
  · exact h2 x y γ δ hγ hδ (g.symm.same_side γ hγ (by rwa [union_comm]) hx hy)
      (g.symm.same_side δ hδ (by rwa [union_comm]) hx hy)

end Gluing

/-- **Coordinate lemma.** A set on which some continuous real function is injective is
arc-unique: the arc between two of its points is cut out by an interval of values. -/
theorem arcUnique_of_injOn {π : X → ℝ} (hπ : Continuous π) {E : Set X} (hinj : Set.InjOn π E) :
    ArcUnique E := by
  have key : ∀ (x y : X) (γ δ : Path x y), Function.Injective γ → range γ ⊆ E →
      range δ ⊆ E → range γ ⊆ range δ := by
    intro x y γ δ hγ hrγ hrδ
    rintro _ ⟨t, rfl⟩
    have hfi : Function.Injective (π ∘ γ) := fun u v h ↦
      hγ (hinj (hrγ ⟨u, rfl⟩) (hrγ ⟨v, rfl⟩) h)
    have hfc : Continuous (π ∘ γ) := hπ.comp γ.continuous
    have hmem : π (γ t) ∈ uIcc (π x) (π y) := by
      rcases hfc.strictMono_of_inj hfi with h | h
      · have h0 := h.monotone (unitInterval.nonneg' : 0 ≤ t)
        have h1 := h.monotone (unitInterval.le_one' : t ≤ 1)
        simp only [Function.comp_apply, Path.source, Path.target] at h0 h1
        exact Set.Icc_subset_uIcc ⟨h0, h1⟩
      · have h0 := h.antitone (unitInterval.nonneg' : 0 ≤ t)
        have h1 := h.antitone (unitInterval.le_one' : t ≤ 1)
        simp only [Function.comp_apply, Path.source, Path.target] at h0 h1
        exact Set.Icc_subset_uIcc' ⟨h1, h0⟩
    have hdc : Continuous (π ∘ δ) := hπ.comp δ.continuous
    obtain ⟨s, hs⟩ : π (γ t) ∈ range (π ∘ δ) := by
      rcases le_total (π x) (π y) with hxy | hxy
      · rw [uIcc_of_le hxy] at hmem
        exact intermediate_value_univ 0 1 hdc (by simpa using hmem)
      · rw [uIcc_of_ge hxy] at hmem
        exact intermediate_value_univ 1 0 hdc (by simpa using hmem)
    exact ⟨s, hinj (hrδ ⟨s, rfl⟩) (hrγ ⟨t, rfl⟩) hs⟩
  intro x y γ δ hγ hδ hrγ hrδ
  exact (key x y γ δ hγ hrγ hrδ).antisymm (key x y δ γ hδ hrδ hrγ)

/-- Arc-uniqueness passes to a set whose paths all lie in one stage of an increasing sequence of
arc-unique sets. -/
theorem arcUnique_of_stages {T : ℕ → Set X} {Y : Set X} (hmono : Monotone T)
    (h : ∀ n, ArcUnique (T n))
    (hfin : ∀ γ : C(I, X), range γ ⊆ Y → ∃ n, range γ ⊆ T n) : ArcUnique Y := by
  intro x y γ δ hγ hδ hrγ hrδ
  obtain ⟨m, hm⟩ := hfin γ.toContinuousMap hrγ
  obtain ⟨n, hn⟩ := hfin δ.toContinuousMap hrδ
  exact h (max m n) x y γ δ hγ hδ (hm.trans (hmono (le_max_left m n)))
    (hn.trans (hmono (le_max_right m n)))

/-- An increasing union of arc-connected sets is arc-connected. -/
theorem injectivelyPathConnectedSpace_iUnion_of_monotone {T : ℕ → Set X} (hmono : Monotone T)
    (h : ∀ n, InjectivelyPathConnectedSpace (T n)) : InjectivelyPathConnectedSpace (⋃ n,
        T n : Set X) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp x.property
  obtain ⟨n, hn⟩ := mem_iUnion.mp y.property
  have hx : (x : X) ∈ T (max m n) := hmono (le_max_left m n) hm
  have hy : (y : X) ∈ T (max m n) := hmono (le_max_right m n) hn
  have hne : (⟨x, hx⟩ : T (max m n)) ≠ ⟨y, hy⟩ := fun h ↦
    hxy (Subtype.ext (by simpa using h))
  obtain ⟨p, hp⟩ := (h (max m n)).exists_injective_path _ _ hne
  let f : T (max m n) → (⋃ n, T n : Set X) := fun z ↦ ⟨z, mem_iUnion.mpr ⟨max m n, z.property⟩⟩
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have hfi : Function.Injective f := fun u v h ↦ by
    have h' := congrArg Subtype.val h
    exact Subtype.ext h'
  exact ⟨(p.map hf).cast rfl rfl, hfi.comp hp⟩

/-- Arc-uniqueness of a set gives arc-uniqueness of the whole subspace. -/
theorem arcUnique_univ_subtype {S : Set X} (h : ArcUnique S) : ArcUnique (Set.univ : Set S) := by
  intro x y γ δ hγ hδ _ _
  have := h x y (γ.map continuous_subtypeVal) (δ.map continuous_subtypeVal)
    (Subtype.val_injective.comp hγ) (Subtype.val_injective.comp hδ)
    (by rintro _ ⟨t, rfl⟩; exact (γ t).property)
    (by rintro _ ⟨t, rfl⟩; exact (δ t).property)
  simp only [Path.map_coe, range_comp] at this
  exact Subtype.val_injective.image_injective this

/-- Bridge to the catalogue notion of a uniquely arcwise connected continuum. -/
theorem isUniquelyArcwiseConnected_of {Y : Type*} [TopologicalSpace Y] (hm : IsMetricContinuum Y)
    (ha : InjectivelyPathConnectedSpace Y) (hu : ArcUnique (Set.univ : Set Y)) :
    HoustonAndNadlerContinua.IsUniquelyArcwiseConnected Y := by
  have hpath : ∀ (x y : Y) (A : Set Y) (e : I ≃ₜ A), (e 0).val = x → (e 1).val = y →
      ∃ γ : Path x y, Function.Injective γ ∧ range γ = A := by
    intro x y A e h0 h1
    refine ⟨⟨⟨fun t ↦ (e t).val, by fun_prop⟩, h0, h1⟩,
      Subtype.val_injective.comp e.injective, ?_⟩
    ext z
    constructor
    · rintro ⟨t, rfl⟩
      exact (e t).property
    · intro hz
      exact ⟨e.symm ⟨z, hz⟩, by simp⟩
  have : TopologicalSpace.MetrizableSpace Y := hm.2
  refine ⟨hm, .of_injectivelyPathConnectedSpace, fun x y _ A B ⟨e, he0, he1⟩ ⟨f, hf0, hf1⟩ ↦ ?_⟩
  obtain ⟨γ, hγ, rfl⟩ := hpath x y A e he0 he1
  obtain ⟨δ, hδ, rfl⟩ := hpath x y B f hf0 hf1
  exact hu x y γ δ hγ hδ (subset_univ _) (subset_univ _)

/-- A compact metric space admitting, for every `ε > 0`, a continuous surjection onto `[0, 1]`
whose fibres have diameter less than `ε` is connected (a restatement of
`TopologyByExample.ArcLike.HasIntervalMaps.connectedSpace`). -/
theorem connectedSpace_of_epsMaps {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (h : ∀ ε : ℝ, 0 < ε → ∃ f : Y → Set.Icc (0 : ℝ) 1, Continuous f ∧ Function.Surjective f ∧
      ∀ y : Set.Icc (0 : ℝ) 1, ∀ x₁ x₂ : Y, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε) :
    ConnectedSpace Y :=
  ArcLike.HasIntervalMaps.connectedSpace fun ε hε ↦
    let ⟨f, hc, hs, hfib⟩ := h ε hε
    ⟨⟨f, hc⟩, hs, fun x y he ↦ hfib _ x y rfl he.symm⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_002

-- Source: TbeOp0498.lean
section _Consolidated_003

/-!
# The pseudo-arc is not pseudo-contractible

TBE-OP-0498, a consequence of Sobolewski’s characterization of pseudo-contractible
chainable continua. The proof, adapting the obstruction of Illanes, *Pseudo-homotopies
of the pseudo-arc*, Theorem 3, is `PseudoArcConstruction.not_pseudoContractible`; it
needs only that the parameter space be compact and connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-- The pseudo-arc of the catalogue admits no pseudo-contraction. -/
theorem proved : KuperbergPseudoArcNotPseudoContractible := by
  rintro ⟨C, _, a, b, x₀, F, ⟨⟨_, _, _, _⟩, _⟩, hF, ha, hb⟩
  exact PseudoArcConstruction.not_pseudoContractible ⟨C, _, a, b, x₀, F, inferInstance,
    inferInstance, hF, ha, hb⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0498

end
end _Consolidated_003

-- Source: TbeOp0917/Local.lean
section _Consolidated_004

/-!
# Local inverse branches of an exactly k-to-one map

Separate the points in a fiber by disjoint closures of members of a countable
basis. There are only countably many choices for the tuple of these closed
sets. Baire category supplies a nonempty open set over which one fixed tuple
works. Each of the closed sets then gives one continuous inverse branch.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {k : ℕ}

/-- The local obstruction to an exactly k-to-one map. -/
def Twins (X : Type) [TopologicalSpace X] : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ Disjoint U V ∧
    ∃ g h : X → X, ContinuousOn g U ∧ ContinuousOn h V ∧
      MapsTo g U V ∧ MapsTo h V U ∧ LeftInvOn h g U ∧ LeftInvOn g h V

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]
  [CompactSpace Y] [T2Space Y] [Nonempty Y] {f : X → Y}

/-- A single tuple of disjoint closed sets meets each fiber over an open set. -/
theorem closed_branches (hf : Continuous f) (hk : IsExactlyKToOne k f) :
    ∃ (W : Set Y) (C : Fin k → Set X), IsOpen W ∧ W.Nonempty ∧
      (∀ i, IsClosed (C i)) ∧ Pairwise (fun i j ↦ Disjoint (C i) (C j)) ∧
      ∀ y ∈ W, ∀ i, y ∈ f '' C i := by
  classical
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  let I := {b : Fin k → countableBasis X //
    Pairwise fun i j ↦ Disjoint (closure (b i).val) (closure (b j).val)}
  let C (b : I) (i : Fin k) := closure (b.val i).val
  let F (b : I) := ⋂ i, f '' C b i
  have hF (b : I) : IsClosed (F b) :=
    isClosed_iInter fun i ↦ hf.isClosedMap _ isClosed_closure
  have cov : ⋃ b, F b = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨hfin, hc⟩ := hk y
    have : Finite (f ⁻¹' {y}) := hfin.to_subtype
    have he : Nat.card (f ⁻¹' {y}) = k := by simpa [Nat.card_coe_set_eq] using hc
    let e : Fin k ≃ (f ⁻¹' {y}) :=
      (finCongr he.symm).trans (Finite.equivFin _).symm
    obtain ⟨U, hu, hd⟩ := hfin.t2_separation
    choose B hb hx hs using fun i ↦ (isBasis_countableBasis X).exists_closure_subset
      ((hu (e i).val).2.mem_nhds (hu (e i).val).1)
    have h : Pairwise (fun i j ↦ Disjoint (closure (B i)) (closure (B j))) := by
      intro i j hij
      exact (hd (e i).property (e j).property
        (fun h ↦ hij (e.injective (Subtype.ext h)))).mono (hs i) (hs j)
    refine mem_iUnion.mpr ⟨⟨fun i ↦ ⟨B i, hb i⟩, h⟩, mem_iInter.mpr fun i ↦ ?_⟩
    exact ⟨(e i).val, subset_closure (hx i), (e i).property⟩
  obtain ⟨b, hb⟩ := nonempty_interior_of_iUnion_of_closed hF cov
  exact ⟨_, C b, isOpen_interior, hb, fun _ ↦ isClosed_closure, b.property,
    fun _ hy ↦ mem_iInter.mp (interior_subset hy)⟩

/-- A constant multiplicity of at least two forces disjoint homeomorphic opens. -/
theorem twins_of_exactly (hf : Continuous f) (hk : IsExactlyKToOne k f) (h2 : 2 ≤ k) :
    Twins X := by
  classical
  obtain ⟨W, C, ho, ⟨y, hy⟩, hc, hd, hm⟩ := closed_branches hf hk
  have : Nonempty X := by
    obtain ⟨x, -⟩ := hm y hy ⟨0, by omega⟩
    exact ⟨x⟩
  choose! s hs hfs using fun i z (hz : z ∈ W) ↦ hm z hz i
  have cover {x : X} (hx : f x ∈ W) : ∃ i, s i (f x) = x := by
    have hinj : Injective (fun i ↦ s i (f x)) := by
      intro i j hij
      change s i (f x) = s j (f x) at hij
      by_contra hn
      exact disjoint_left.mp (hd hn) (hs i _ hx) (hij.symm ▸ hs j _ hx)
    have he : range (fun i ↦ s i (f x)) = f ⁻¹' {f x} := by
      apply eq_of_subset_of_ncard_le _ _ (hk (f x)).1
      · rintro _ ⟨i, rfl⟩
        exact hfs i _ hx
      · rw [(hk _).2, ncard_range_of_injective hinj, Nat.card_fin]
    exact he.symm.subset (mem_preimage.mpr rfl)
  let U (i : Fin k) := C i ∩ f ⁻¹' W
  have heq (i : Fin k) {x} (hx : x ∈ U i) : s i (f x) = x := by
    obtain ⟨j, hj⟩ := cover hx.2
    by_cases hij : i = j
    · exact hij.symm ▸ hj
    exact (disjoint_left.mp (hd hij) hx.1 (hj ▸ hs j _ hx.2)).elim
  have hU (i : Fin k) : IsOpen (U i) := by
    have he : U i = (f ⁻¹' W) \ ⋃ j : {j // j ≠ i}, C j.val := by
      ext x
      constructor
      · rintro ⟨hx, hx'⟩
        refine ⟨hx', fun hm ↦ ?_⟩
        obtain ⟨j, hj⟩ := mem_iUnion.mp hm
        exact disjoint_left.mp (hd j.property) hj hx
      · rintro ⟨hx, hn⟩
        obtain ⟨j, hj⟩ := cover hx
        have hmem : x ∈ C j := hj ▸ hs j _ hx
        by_cases he : j = i
        · exact ⟨he ▸ hmem, hx⟩
        exact (hn (mem_iUnion.mpr ⟨⟨j, he⟩, hmem⟩)).elim
    rw [he]
    exact (ho.preimage hf).sdiff (isClosed_iUnion_of_finite fun _ ↦ hc _)
  have hcont (i : Fin k) : ContinuousOn (s i) W := by
    rw [continuousOn_iff_continuous_domRestrict, continuous_iff_isClosed]
    intro D hD
    have he : (W.domRestrict (s i)) ⁻¹' D = Subtype.val ⁻¹' (f '' (D ∩ C i)) := by
      ext z
      constructor
      · exact fun hz ↦ ⟨_, ⟨hz, hs i _ z.property⟩, hfs i _ z.property⟩
      · rintro ⟨x, ⟨hx, hx'⟩, hxz⟩
        change s i z.val ∈ D
        rw [← hxz, heq i ⟨hx', show f x ∈ W by rw [hxz]; exact z.property⟩]
        exact hx
    rw [he]
    exact (hf.isClosedMap _ (hD.inter (hc i))).preimage continuous_subtypeVal
  have hgo (i j : Fin k) : MapsTo (s i ∘ f) (U j) (U i) := by
    intro x hx
    exact ⟨hs i _ hx.2, show f (s i (f x)) ∈ W by rw [hfs i _ hx.2]; exact hx.2⟩
  have hback (i j : Fin k) : LeftInvOn (s i ∘ f) (s j ∘ f) (U i) := by
    intro x hx
    change s i (f (s j (f x))) = x
    rw [hfs j _ hx.2, heq i hx]
  let i : Fin k := ⟨0, by omega⟩
  let j : Fin k := ⟨1, by omega⟩
  refine ⟨U i, U j, hU i, hU j, ⟨s i y, hs i _ hy, ?_⟩,
    (hd (show i ≠ j by simp [i, j])).mono inter_subset_left inter_subset_left,
    s j ∘ f, s i ∘ f, (hcont j).comp hf.continuousOn (fun _ hx ↦ hx.2),
    (hcont i).comp hf.continuousOn (fun _ hx ↦ hx.2), hgo j i, hgo i j, hback i j, hback j i⟩
  change f (s i y) ∈ W
  rw [hfs i _ hy]
  exact hy

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end
end _Consolidated_004

-- Source: TbeOp2472/Grid.lean
section _Consolidated_005

/-!
# A connected relation on the simple triod

The relation is a polygonal path in the square of the triod. Positions are recorded on a grid
in quarter units. Its blue coordinate covers all three arms. Its red coordinate misses the
upper endpoint, and the path avoids its reflection across the diagonal.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2472

open HoustonAndNadlerContinua (simpleTriodSet)

private abbrev Point := ℤ × ℤ
private abbrev PairPos := Point × Point
private abbrev Box := PairPos × PairPos

private def horiz (a b : ℤ) : Point × Point := ((a, 0), (b, 0))

private def vert (a b : ℤ) : Point × Point := ((0, a), (0, b))

private def box (red blue : Point × Point) : Box := ((red.1, blue.1), (red.2, blue.2))

-- Consecutive boxes meet. In a box only one token moves, along one straight arm.
private def route : Fin 13 → Box := ![
  box (horiz (-2) (-2)) (horiz (-4) (-3)),
  box (horiz (-2) (-1)) (horiz (-3) (-3)),
  box (horiz (-1) (-1)) (horiz (-3) (-2)),
  box (horiz (-1) 0) (horiz (-2) (-2)),
  box (horiz 0 0) (horiz (-2) (-1)),
  box (vert 0 1) (horiz (-1) (-1)),
  box (vert 1 1) (horiz (-1) 4),
  box (vert 0 1) (horiz 2 2),
  box (horiz (-2) 0) (horiz 2 2),
  box (horiz (-2) (-2)) (horiz 1 2),
  box (horiz (-4) (-2)) (horiz 1 1),
  box (horiz (-4) (-4)) (horiz 0 1),
  box (horiz (-4) (-4)) (vert 0 4)]

private def withinArms (a b : Point) : Prop :=
  (a.2 = 0 ∧ b.2 = 0 ∧ -4 ≤ a.1 ∧ b.1 ≤ 4) ∨
  (a.1 = 0 ∧ b.1 = 0 ∧ 0 ≤ a.2 ∧ b.2 ≤ 4)

private instance (a b : Point) : Decidable (withinArms a b) := by
  unfold withinArms
  infer_instance

private theorem route_valid (i : Fin 13) :
    (route i).1 ≤ (route i).2 ∧
      withinArms (route i).1.1 (route i).2.1 ∧ withinArms (route i).1.2 (route i).2.2 := by
  decide +revert

private noncomputable def scale (a : Point) : ℝ × ℝ := (a.1 / 4, a.2 / 4)

private theorem scale_le {a b : Point} : scale a ≤ scale b ↔ a ≤ b := by
  norm_num [scale, Prod.le_def, div_le_div_iff_of_pos_right]

private noncomputable def grid (a : PairPos) := (scale a.1, scale a.2)

private theorem grid_le {a b : PairPos} : grid a ≤ grid b ↔ a ≤ b := by
  exact and_congr scale_le scale_le

private noncomputable def segmentBox (i : Fin 13) := Icc (grid (route i).1) (grid (route i).2)

private noncomputable def pathSet := ⋃ i, segmentBox i

private theorem inside {a b : Point} (h : withinArms a b) {x : ℝ × ℝ}
    (hl : scale a ≤ x) (hu : x ≤ scale b) : x ∈ simpleTriodSet := by
  rcases a with ⟨ax, ay⟩
  rcases b with ⟨bx, by'⟩
  rcases x with ⟨x, y⟩
  change (0 ≤ x ∧ x ≤ 1 ∧ y = 0) ∨ (-1 ≤ x ∧ x ≤ 0 ∧ y = 0) ∨
    (x = 0 ∧ 0 ≤ y ∧ y ≤ 1)
  change (ax : ℝ) / 4 ≤ x ∧ (ay : ℝ) / 4 ≤ y at hl
  change x ≤ (bx : ℝ) / 4 ∧ y ≤ (by' : ℝ) / 4 at hu
  rcases h with ⟨rfl, rfl, ha, hb⟩ | ⟨rfl, rfl, ha, hb⟩
  · have hax : (-4 : ℝ) ≤ ax := by exact_mod_cast ha
    have hbx : (bx : ℝ) ≤ 4 := by exact_mod_cast hb
    by_cases hx : 0 ≤ x
    · left; push_cast at *; exact ⟨hx, by linarith, by linarith⟩
    · right; left; push_cast at *; exact ⟨by linarith, le_of_not_ge hx, by linarith⟩
  · have hay : (0 : ℝ) ≤ ay := by exact_mod_cast ha
    have hby : (by' : ℝ) ≤ 4 := by exact_mod_cast hb
    right; right; push_cast at *; exact ⟨by linarith, by linarith, by linarith⟩

private theorem triod_pair {p} (hp : p ∈ pathSet) :
    p.1 ∈ simpleTriodSet ∧ p.2 ∈ simpleTriodSet := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  have h := route_valid i
  exact ⟨inside h.2.1 hi.1.1 hi.2.1, inside h.2.2 hi.1.2 hi.2.2⟩

private theorem path_connected : IsConnected pathSet := by
  apply IsConnected.iUnion_of_chain
  · intro i
    have h := grid_le.mpr (route_valid i).1
    change IsConnected (Icc _ _)
    rw [← Icc_prod_Icc, ← Icc_prod_Icc, ← Icc_prod_Icc]
    exact ((isConnected_Icc h.1.1).prod (isConnected_Icc h.1.2)).prod
      ((isConnected_Icc h.2.1).prod (isConnected_Icc h.2.2))
  · intro i
    let j := Order.succ i
    have h : (route i).1 ⊔ (route j).1 ≤ (route i).2 ⊓ (route j).2 := by
      change (route i).1 ⊔ (route (Order.succ i)).1 ≤
        (route i).2 ⊓ (route (Order.succ i)).2
      decide +revert
    refine ⟨grid ((route i).1 ⊔ (route j).1), ?_, ?_⟩
    · exact ⟨grid_le.mpr le_sup_left, grid_le.mpr (h.trans inf_le_left)⟩
    · exact ⟨grid_le.mpr le_sup_right, grid_le.mpr (h.trans inf_le_right)⟩

private theorem path_no_swap {p} (hp : p ∈ pathSet) (hq : p.swap ∈ pathSet) : False := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨j, hj⟩ := mem_iUnion.mp hq
  have bad : ∀ i j : Fin 13, ¬ ((route i).1 ≤ (route j).2.swap ∧
      (route j).1 ≤ (route i).2.swap) := by decide
  apply bad i j
  exact ⟨grid_le.mp ⟨hi.1.1.trans hj.2.2, hi.1.2.trans hj.2.1⟩,
    grid_le.mp ⟨hj.1.1.trans hi.2.2, hj.1.2.trans hi.2.1⟩⟩

private theorem blue_covered (p : simpleTriodSet) :
    ∃ i : Fin 13, scale (route i).1.2 ≤ p.val ∧ p.val ≤ scale (route i).2.2 := by
  obtain ⟨⟨x, y⟩, hx⟩ := p
  change ∃ i, scale (route i).1.2 ≤ (x, y) ∧ (x, y) ≤ scale (route i).2.2
  change (0 ≤ x ∧ x ≤ 1 ∧ y = 0) ∨ (-1 ≤ x ∧ x ≤ 0 ∧ y = 0) ∨
    (x = 0 ∧ 0 ≤ y ∧ y ≤ 1) at hx
  rcases hx with ⟨h₁, h₂, rfl⟩ | ⟨h₁, h₂, rfl⟩ | ⟨rfl, h₁, h₂⟩
  · refine ⟨6, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind
  · by_cases h₃ : x ≤ -3 / 4
    · refine ⟨0, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    by_cases h₄ : x ≤ -2 / 4
    · refine ⟨2, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    by_cases h₅ : x ≤ -1 / 4
    · refine ⟨4, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    refine ⟨6, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind
  · refine ⟨12, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind

/-- An oriented continuum in the square of the triod covers all blue positions, omits a
red endpoint, and is disjoint from its coordinate transpose. -/
theorem triod_relation :
    ∃ (K : Set (simpleTriodSet × simpleTriodSet)) (o : simpleTriodSet),
      IsCompact K ∧ IsConnected K ∧ (∀ y, ∃ x, (x, y) ∈ K) ∧
      (∀ p ∈ K, p.1 ≠ o) ∧ (∀ p ∈ K, p.swap ∉ K) := by
  let v (p : simpleTriodSet × simpleTriodSet) := (p.1.val, p.2.val)
  let K := v ⁻¹' pathSet
  have he : IsEmbedding v := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have hcover : v '' K = pathSet := by
    apply Subset.antisymm (image_preimage_subset _ _)
    intro p hp
    exact ⟨(⟨p.1, (triod_pair hp).1⟩, ⟨p.2, (triod_pair hp).2⟩), hp, rfl⟩
  let o : simpleTriodSet := ⟨(0, 1), Or.inr (Or.inr ⟨rfl, zero_le_one, le_rfl⟩)⟩
  refine ⟨K, o, ?_, ?_, ?_, ?_, fun _ hp hsw => path_no_swap hp hsw⟩
  · rw [he.isCompact_iff, hcover]
    exact isCompact_iUnion fun _ => isCompact_Icc
  · refine ⟨?_, he.isInducing.isPreconnected_image.mp (hcover ▸ path_connected.isPreconnected)⟩
    obtain ⟨p, hp⟩ := path_connected.nonempty
    rw [← hcover] at hp
    obtain ⟨q, hq, -⟩ := hp
    exact ⟨q, hq⟩
  · intro y
    obtain ⟨i, hl, hu⟩ := blue_covered y
    let x := scale (route i).1.1
    have h := (grid_le.mpr (route_valid i).1).1
    have hp : (x, y.val) ∈ pathSet := mem_iUnion.mpr ⟨i, ⟨⟨le_rfl, hl⟩, ⟨h, hu⟩⟩⟩
    exact ⟨⟨x, (triod_pair hp).1⟩, hp⟩
  · rintro ⟨x, y⟩ hp rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    have bound : ∀ j : Fin 13, (route j).2.1.2 ≤ 1 := by decide
    have hb : (((route i).2.1.2 : ℤ) : ℝ) ≤ 1 := by exact_mod_cast bound i
    have hu := hi.2.1.2
    change 1 ≤ (((route i).2.1.2 : ℤ) : ℝ) / 4 at hu
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp2472

end
end _Consolidated_005

-- Source: TbeOp3608/Cross.lean
section _Consolidated_006

/-!
# A four-sheeted covering of a figure eight

The preimage of the two coordinate circles under coordinatewise squaring in the torus
consists of two horizontal and two vertical circles.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

/-- The ambient product of two circles. -/
abbrev Torus := Circle × Circle

/-- The two coordinate circles in the torus. -/
def cross : Set Torus := {q | q.1 = 1 ∨ q.2 = 1}

/-- The coordinatewise squaring map. -/
abbrev sqMap : Torus →* Torus := powMonoidHom 2

/-- The inverse image of the two circles contains four circles. -/
def grid : Set Torus := sqMap ⁻¹' cross

/-- The restricted four-sheeted covering map. -/
def cover : ↥grid → ↥cross := cross.restrictPreimage sqMap

private theorem connected_gridlines (S : Set Circle) (hS : S.Nonempty) :
    IsConnected {q : Torus | q.1 ∈ S ∨ q.2 ∈ S} := by
  obtain ⟨a, ha⟩ := hS
  let X := {q : Torus | q.1 ∈ S ∨ q.2 ∈ S}
  let C := connectedComponentIn X (a, a)
  have haa : (a, a) ∈ C := mem_connectedComponentIn (show (a,a) ∈ X from Or.inl ha)
  have hline {f : Circle → Torus} (hf : Continuous f) (hX : ∀ t, f t ∈ X)
      {b : Circle} (hb : f b ∈ C) : ∀ t, f t ∈ C := by
    intro t
    change f t ∈ connectedComponentIn X (a, a)
    rw [connectedComponentIn_eq hb]
    exact (isPreconnected_range hf).subset_connectedComponentIn (mem_range_self b)
      (range_subset_iff.mpr hX) (mem_range_self t)
  have hvert (y : Circle) : (a, y) ∈ C :=
    hline (f := Prod.mk a) (continuous_const.prodMk continuous_id) (fun _ ↦ Or.inl ha) haa y
  have hhor (x : Circle) : (x, a) ∈ C :=
    hline (f := fun t ↦ (t, a)) (continuous_id.prodMk continuous_const) (fun _ ↦ Or.inr ha) haa x
  have hXC : X ⊆ C := by
    rintro ⟨x,y⟩ (hx | hy)
    · exact hline (f := Prod.mk x) (continuous_const.prodMk continuous_id)
        (fun _ ↦ Or.inl hx) (hhor x) y
    · exact hline (f := fun t ↦ (t, y)) (continuous_id.prodMk continuous_const)
        (fun _ ↦ Or.inr hy) (hvert y) x
  have eq := hXC.antisymm (connectedComponentIn_subset X (a, a))
  change IsConnected X
  rw [eq]
  exact isConnected_connectedComponentIn_iff.mpr (show (a,a) ∈ X from Or.inl ha)

/-- The two coordinate circles form a compact, nondegenerate metric continuum. -/
theorem metric_cross : IsMetricContinuum ↥cross := by
  have hc : IsClosed cross := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have : IsConnected cross := connected_gridlines {1} (singleton_nonempty 1)
  refine ⟨⟨?_, isCompact_iff_compactSpace.mp hc.isCompact, isConnected_iff_connectedSpace.mp this,
    inferInstance⟩, inferInstance⟩
  exact ⟨⟨⟨(-1, 1), Or.inr rfl⟩, ⟨(1, 1), Or.inl rfl⟩, fun h ↦
    Circle.neg_ne_self 1 (congrArg (fun z : ↥cross ↦ z.val.1) h)⟩⟩

/-- The square grid in the fourfold cover is a compact, nondegenerate metric continuum. -/
theorem metric_grid : IsMetricContinuum ↥grid := by
  have hc : IsClosed cross := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have hg : IsClosed grid := hc.preimage (continuous_pow 2)
  have hconn : IsConnected grid := connected_gridlines {a : Circle | a ^ 2 = 1}
    ⟨1, one_pow 2⟩
  refine ⟨⟨?_, isCompact_iff_compactSpace.mp hg.isCompact, isConnected_iff_connectedSpace.mp hconn,
    inferInstance⟩, inferInstance⟩
  exact ⟨⟨⟨(-1, 1), Or.inr (one_pow 2)⟩, ⟨(1, 1), Or.inl (one_pow 2)⟩, fun h ↦
    Circle.neg_ne_self 1 (congrArg (fun z : ↥grid ↦ z.val.1) h)⟩⟩

/-- The two square roots of the square of a point on the circle are an antipodal pair. -/
theorem circle_square_eq {a b : Circle} : a ^ 2 = b ^ 2 ↔ a = b ∨ a = -b := by
  rw [← Circle.coe_inj, Circle.coe_pow, Circle.coe_pow, sq_eq_sq_iff_eq_or_eq_neg]
  simp only [Circle.coe_inj, ← Circle.coe_neg]

/-- Every point of the circle has a square root. -/
theorem square_surjective : Surjective (fun z : Circle ↦ z ^ 2) :=
  (Circle.isQuotientCoveringMap_npow 2).surjective

private theorem sq_fiber (q : Torus) :
    (sqMap ⁻¹' {sqMap q}) = ({q.1, -q.1} : Set Circle) ×ˢ {q.2, -q.2} := by
  ext ⟨a,b⟩
  change ((a ^ 2, b ^ 2) = (q.1 ^ 2, q.2 ^ 2)) ↔ _
  simp [Prod.ext_iff, circle_square_eq]

/-- Squaring both coordinates is surjective on the full torus. -/
theorem sqMap_surjective : Surjective sqMap := by
  rintro ⟨a, b⟩
  obtain ⟨x, rfl⟩ := square_surjective a
  obtain ⟨y, rfl⟩ := square_surjective b
  exact ⟨(x,y), rfl⟩

private theorem covering_sqMap : _root_.IsCoveringMap sqMap := by
  have hq : IsQuotientMap sqMap := .of_surjective_continuous sqMap_surjective (continuous_pow 2)
  apply (hq.isQuotientCoveringMap_of_isDiscrete_ker_monoidHom ?_).isCoveringMap
  apply Set.Finite.isDiscrete
  have hf := sq_fiber (1, 1)
  change (sqMap ⁻¹' {((1 : Circle), (1 : Circle))}).Finite
  rw [show ((1 : Circle), (1 : Circle)) = sqMap (1, 1) by simp [sqMap], hf]
  exact (toFinite _).prod (toFinite _)

/-- The grid projects onto the figure eight as a genuine four-fold covering. -/
theorem cover_four : HoustonAndNadlerContinua.IsKFoldCoveringMap 4 cover := by
  have hcov := covering_sqMap.restrictPreimage cross
  refine ⟨⟨hcov.continuous, ?_, ?_⟩, ?_⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := sqMap_surjective y
    exact ⟨⟨x, hy⟩, rfl⟩
  · intro y
    obtain ⟨hd, U, hy, hU, _, e, he⟩ := hcov y
    exact ⟨U, cover ⁻¹' {y}, inferInstance, hU, hy, hd, e, he⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := sqMap_surjective y
    let A := cover ⁻¹' {(⟨sqMap x, hy⟩ : ↥cross)}
    have hi : Subtype.val '' A = sqMap ⁻¹' {sqMap x} := by
      ext a
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact congrArg Subtype.val (show cover b = _ from hb)
      · intro ha
        have he : sqMap a = sqMap x := ha
        exact ⟨⟨a, show sqMap a ∈ cross from he.symm ▸ hy⟩, Subtype.ext he, rfl⟩
    rw [sq_fiber] at hi
    have h₁ : A.Finite := (finite_image_iff Subtype.val_injective.injOn).mp
      (hi ▸ (toFinite _).prod (toFinite _))
    refine ⟨h₁, ?_⟩
    change A.ncard = 4
    rw [← ncard_image_of_injective A Subtype.val_injective, hi, ncard_prod,
      ncard_pair (Circle.neg_ne_self x.1).symm, ncard_pair (Circle.neg_ne_self x.2).symm]

end TopologyByExample.OpenProblems.Solutions.TbeOp3608

end
end _Consolidated_006

-- Source: TbeOp3999.lean
section _Consolidated_007

/-!
# A disk retraction with at most one exceptional value

Fix the boundary point `(1, 0)`. The retraction fixes the circle and sends the open disk
to that point. Each fiber is a singleton or the open disk together with one boundary
point. The latter is path connected by radial segments through the origin. Above every
other boundary point, a convergent sequence eventually has its unique lifts on the boundary.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3999

open HoustonAndNadlerContinua Set Filter Topology

private abbrev Disk := ↥closedTwoDiskSet
private abbrev Boundary := ↥unitCirclePlaneSet

private def tip : Boundary := ⟨(1, 0), by norm_num [unitCirclePlaneSet]⟩
private def origin : Disk := ⟨(0, 0), by norm_num [closedTwoDiskSet]⟩
private def incl (y : Boundary) : Disk := ⟨y.val, y.property.le⟩

private noncomputable def retract (x : Disk) : Boundary := by
  classical
  exact if h : x.val ∈ unitCirclePlaneSet then ⟨x.val, h⟩ else tip

private theorem retract_incl (y : Boundary) : retract (incl y) = y := by
  simp [retract, incl, y.property]

private theorem eq_incl_of_retract {x : Disk} {y : Boundary}
    (hy : y ≠ tip) (hxy : retract x = y) : x = incl y := by
  classical
  unfold retract at hxy
  split at hxy
  · exact Subtype.ext (congrArg (fun z : Boundary => z.val) hxy)
  · exact (hy hxy.symm).elim

private def radial (x : Disk) (s : unitInterval) : Disk :=
  ⟨(s.val * x.val.1, s.val * x.val.2), by
    change (s.val * x.val.1) ^ 2 + (s.val * x.val.2) ^ 2 ≤ 1
    have hx : x.val.1 ^ 2 + x.val.2 ^ 2 ≤ 1 := x.property
    calc
      _ = s.val ^ 2 * (x.val.1 ^ 2 + x.val.2 ^ 2) := by ring
      _ ≤ s.val ^ 2 * 1 := mul_le_mul_of_nonneg_left hx (sq_nonneg _)
      _ ≤ 1 := by nlinarith [s.property.1, s.property.2, mul_nonneg s.property.1
                                  (sub_nonneg.mpr s.property.2)]⟩

private theorem radial_one (x : Disk) : radial x 1 = x := by
  apply Subtype.ext
  simp [radial]

private theorem radial_strict (x : Disk) (s : unitInterval) (hs : s ≠ 1) :
    (radial x s).val ∉ unitCirclePlaneSet := by
  have hlt : s.val < 1 := lt_of_le_of_ne s.property.2 (fun h => hs (Subtype.ext h))
  have hpos : 0 < 1 + s.val := by linarith [s.property.1]
  have hh : s.val ^ 2 < 1 := by nlinarith [mul_pos (sub_pos.mpr hlt) hpos]
  have hx : x.val.1 ^ 2 + x.val.2 ^ 2 ≤ 1 := x.property
  have hm := mul_le_mul_of_nonneg_left hx (sq_nonneg s.val)
  change ¬ (s.val * x.val.1) ^ 2 + (s.val * x.val.2) ^ 2 = 1
  intro he
  nlinarith

private theorem tipFiber : IsConnected (retract ⁻¹' {tip}) := by
  classical
  apply IsPathConnected.isConnected
  refine ⟨origin, ?_, ?_⟩
  · change retract origin = tip
    norm_num [retract, origin, unitCirclePlaneSet]
  · intro x hx
    let p : Path origin x :=
      ⟨⟨radial x, by unfold radial; fun_prop⟩, by apply Subtype.ext; simp [radial, origin],
        radial_one x⟩
    refine ⟨p, fun s => ?_⟩
    change retract (radial x s) = tip
    by_cases hs : s = 1
    · simpa [hs, radial_one] using hx
    · simp [retract, radial_strict x s hs]

/-- A retraction with connected fibers has at most one exceptional value in the stated sense. -/
theorem proved : LelekMonotoneRetractionDiskToCircleAlmostEverywhereValueContinuous := by
  classical
  refine ⟨retract, retract_incl, ?_, (Set.finite_singleton tip).subset ?_⟩
  · intro y
    by_cases hy : y = tip
    · simpa [hy] using tipFiber
    · have hf : retract ⁻¹' {y} = {incl y} := by
        ext x
        change (retract x = y) ↔ x = incl y
        exact ⟨eq_incl_of_retract hy, fun h => h ▸ retract_incl y⟩
      rw [hf]
      exact isConnected_singleton
  · intro y hbad
    by_contra hy
    apply hbad
    intro ys xs x hys hlift hcluster
    have he : xs =ᶠ[atTop] fun n => incl (ys n) := by
      filter_upwards [hys.eventually_ne hy] with n hn
      exact eq_incl_of_retract hn (hlift n)
    have hi : Continuous incl := by unfold incl; fun_prop
    have ht : Tendsto xs atTop (𝓝 (incl y)) := (hi.continuousAt.tendsto.comp hys).congr' he.symm
    obtain ⟨φ, hφ, hlim⟩ := hcluster.tendsto_subseq
    have heq := tendsto_nhds_unique hlim (ht.comp hφ.tendsto_atTop)
    exact heq ▸ retract_incl y

end TopologyByExample.OpenProblems.Solutions.TbeOp3999

end
end _Consolidated_007

-- Source: TbeOp4445/Comb.lean
section _Consolidated_008

/-!
# Superstability in the comb continuum

At the midpoint of the limiting tooth the identity can be approximated by maps omitting
the entire tooth. Yet every connected family based at the identity has another member
whose image contains that midpoint. The proof uses boundary bumping in the parameter
continuum and the intermediate value theorem on part of the limiting tooth.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Metric Topology Filter TopologicalSpace
open TopologyByExample.CombSpace
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4445.Comb

/-- The midpoint of the nonisolated tooth of the comb. -/
noncomputable def midpoint : CombSpace :=
  ⟨(0, 1 / 2), Or.inr ⟨zero_mem_teeth, by constructor <;> norm_num⟩⟩

/-- The comb is a nondegenerate compact connected metric space. -/
theorem continuum : IsMetricContinuum CombSpace :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- Truncate horizontal coordinates from below at the abscissa of the nth tooth. -/
private noncomputable def push (n : ℕ) (p : CombSpace) : CombSpace :=
  let r := 1 / ((n : ℝ) + 1)
  ⟨(max p.val.1 r, p.val.2), by
    rcases p.property with h | h
    · exact Or.inl ⟨⟨h.1.1.trans (le_max_left ..), max_le h.1.2 (one_div_succ_mem_Icc n).2⟩, h.2⟩
    · refine Or.inr ⟨?_, h.2⟩
      change max p.val.1 r ∈ teeth
      rcases max_choice p.val.1 r with hmax | hmax
      · simpa only [hmax] using h.1
      · exact hmax.symm ▸ one_div_succ_mem_teeth n⟩

/-- There are arbitrarily small perturbations of the identity missing the midpoint. -/
theorem unstable : IsUnstableMapAt id midpoint := by
  refine ⟨continuous_id, fun ε hε => ?_⟩
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds hε)).exists
  let r := 1 / ((n : ℝ) + 1)
  have hr : 0 < r := by dsimp [r]; positivity
  have hrε : r < ε := hn
  refine ⟨push n, ?_, ?_, ?_⟩
  · exact (((continuous_fst.comp continuous_subtypeVal).max continuous_const).prodMk
      (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
  · intro x
    change max (dist x.val.1 (max x.val.1 r)) (dist x.val.2 x.val.2) < ε
    have hx : 0 ≤ x.val.1 := x.property.elim (fun h => h.1.1) (fun h => (teeth_subset_Icc h.1).1)
    rw [max_lt_iff, dist_self, Real.dist_eq, abs_lt]
    exact ⟨⟨by grind, by grind⟩, hε⟩
  · rintro ⟨x, hx⟩
    have he : max x.val.1 r = 0 := congrArg (fun z : CombSpace => z.val.1) hx
    exact hr.not_ge (le_max_right x.val.1 r |>.trans he.le)

private noncomputable def segment (t : unitInterval) : CombSpace :=
  ⟨(0, 1 / 4 + (t : ℝ) / 2), Or.inr ⟨zero_mem_teeth, by
    constructor <;> linarith [t.property.1, t.property.2]⟩⟩

private theorem continuous_segment : Continuous segment := by
  unfold segment
  fun_prop

/-- A connected family of perturbations starting at the identity cannot miss the midpoint
at every other parameter. -/
theorem superstable : ¬ IsPseudoUnstablePoint midpoint := by
  rintro ⟨C, tC, a, F, hC, hF, ha, hmiss⟩
  have : Nontrivial C := hC.1.1
  have : CompactSpace C := hC.1.2.1
  have : ConnectedSpace C := hC.1.2.2.1
  have : MetrizableSpace C := hC.2
  let : MetricSpace C := metrizableSpaceMetric C
  obtain ⟨δ, hδ, hclose⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hF) (1 / 8 : ℝ) (by norm_num)
  have hball (x : CombSpace) {z : C} (hz : z ∈ ball a δ) :
      dist (F (x, z)).val.2 x.val.2 < 1 / 8 := by
    have hh := @hclose (x, z) (x, a) (by simpa [Prod.dist_eq] using hz)
    rw [ha x] at hh
    exact (le_max_right _ _).trans_lt hh
  obtain ⟨D, haD, hDsub, _, hDc, hDn⟩ :=
    MillerTheory.exists_local_subcontinuum isClosed_univ isPreconnected_univ
      (fun h => not_subsingleton C (Set.subsingleton_of_univ_subsingleton h)) (mem_univ a)
      (ball_mem_nhds a hδ)
  have : PreconnectedSpace D := isPreconnected_iff_preconnectedSpace.mp hDc
  obtain ⟨b, hbD, hba⟩ : ∃ b ∈ D, b ≠ a := by
    by_contra! hall
    exact hDn (fun x hx y hy => (hall x hx).trans (hall y hy).symm)
  let G (z : unitInterval × D) := (F (segment z.1, z.2.val)).val
  have hG : Continuous G := continuous_subtypeVal.comp (hF.comp
    ((continuous_segment.comp continuous_fst).prodMk (continuous_subtypeVal.comp continuous_snd)))
  have hheight (t : unitInterval) (z : D) :
      |(G (t, z)).2 - (1 / 4 + (t : ℝ) / 2)| < 1 / 8 :=
    hball _ (hDsub z.property).2
  have hfst (t : unitInterval) (z : D) : (G (t, z)).1 = 0 := by
    have he := fst_eq_of_isPreconnected (isPreconnected_range hG)
      (fun _ ⟨w, hw⟩ => hw ▸ (F (segment w.1, w.2.val)).property) (by
        rintro _ ⟨⟨u, v⟩, rfl⟩
        linarith [(abs_lt.mp (hheight u v)).1, u.property.1])
      (mem_range_self (t, z)) (mem_range_self (0, ⟨a, haD⟩))
    simpa [G, ha, segment] using he
  let b' : D := ⟨b, hbD⟩
  let g (t : unitInterval) := (G (t, b')).2
  have hg : Continuous g := continuous_snd.comp (hG.comp (continuous_id.prodMk continuous_const))
  have hlo := (abs_lt.mp (hheight 0 b')).2
  have hhi := (abs_lt.mp (hheight 1 b')).1
  have hmid : (1 / 2 : ℝ) ∈ Set.Icc (g 0) (g 1) := by
    change (G (0, b')).2 ≤ 1 / 2 ∧ 1 / 2 ≤ (G (1, b')).2
    norm_num at hlo hhi
    constructor <;> linarith
  obtain ⟨u, hu⟩ := (isPreconnected_range hg).Icc_subset (mem_range_self 0) (mem_range_self 1) hmid
  exact hmiss (segment u) b hba (Subtype.ext (Prod.ext (hfst u b') hu))

end TopologyByExample.OpenProblems.Solutions.TbeOp4445.Comb

end
end _Consolidated_008

-- Source: TbeOp4447.lean
section _Consolidated_009

/-!
# TBE-OP-4447: a finite poset with the fixed point property that is not unicoherent

Ward's Problem 39 of the Houston Problem Book (as catalogued) asks whether a finite partially
ordered set with the fixed point property, in its `T₀` Alexandrov topology (closed sets are the
down-sets, continuous self-maps are the order-preserving maps), must be unicoherent: whenever
`X = A ∪ B` with `A` and `B` closed and connected, must `A ∩ B` be connected? The answer is no.

The example has seventeen points: six points `v₀, …, v₅`, six points `e₀, …, e₅` with `e_i` above
`v_i` and `v_{i+1}` (indices modulo `6`), so that these twelve points form a subdivided hexagon,
and five maximal points `t₀, …, t₄` whose lower covers are `e₀, e₁`; `e₁, e₂`; `e₂, e₃, e₄`;
`e₃, e₄, e₅`; and `e₅, e₀`. Here `v_i` has code `i`, `e_i` has code `6 + i` and `t_j` has code
`12 + j`. The down-sets `A = ↓{t₄, t₀, t₁}` and `B = ↓{t₂, t₃}` are connected and cover the
poset, while `A ∩ B = {v₂, e₂, v₃} ∪ {v₅, e₅, v₀}` is the union of two pieces with no comparable
pair between them, so it is not connected.

The fixed point property is proved by a search evaluated in the kernel (`decide +kernel`): each
point carries a set of allowed values, coded as a bit mask and initially every point other than
itself; the sets are repeatedly shrunk by arc consistency for the order (a value of `y` survives
only if every point above, respectively below, `y` still allows a value above, respectively
below, it), and the search branches on the values of the first point whose set is not a
singleton. Every branch ends with an empty set; in an outside run of the same algorithm the
search visits twelve nodes, and the kernel check takes a few seconds.
`search_sound` proves that a `true` answer rules out every fixed-point-free monotone self-map.
Connectedness of `A` and `B` is proved from walks through all their points along comparable
pairs; `A ∩ B` is separated by the up-sets of its two pieces.

The example was found by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem. It was verified independently by a separate program (which also counted the
`40,543,579` monotone self-maps and found no fixed-point-free one by exhaustive backtracking) and
by the Lean kernel through this file. We searched for, and did not find, a literature source for
the answer. Not claimed as new; the minimality of the example is not claimed; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4447

/-! ### A propagation search for fixed-point-free monotone maps -/

/-- `bigOr m d k` is the bitwise union of the masks `m b` over the bits `b < k` set in `d`. -/
def bigOr (m : ℕ → ℕ) (d : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => if d.testBit k then bigOr m d k ||| m k else bigOr m d k

/-- A bit `a` of `m b`, for a bit `b < k` of `d`, is a bit of `bigOr m d k`. -/
theorem testBit_bigOr (m : ℕ → ℕ) (d a b : ℕ) (hd : d.testBit b = true)
    (ha : (m b).testBit a = true) : ∀ k, b < k → (bigOr m d k).testBit a = true
  | 0, h => absurd h (Nat.not_lt_zero _)
  | k + 1, h => by
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | rfl
    · have ih := testBit_bigOr m d a b hd ha k h
      simp only [bigOr]
      split
      · simp [Nat.testBit_or, ih]
      · exact ih
    · simp [bigOr, hd, Nat.testBit_or, ha]

/-- Revision of the mask `acc` of allowed values of the point `y` against the points `z < k`:
for `z` above `y` keep only the bits of `Ud.getD z 0`, and for `z` below `y` keep only the bits
of `Uu.getD z 0`. The order is given by `up`: `x ≤ y` when bit `y` of `up x` is set. -/
def reviseAux (up : ℕ → ℕ) (Ud Uu : List ℕ) (y : ℕ) : ℕ → ℕ → ℕ
  | 0, acc => acc
  | k + 1, acc =>
    let acc := if (up y).testBit k then acc &&& Ud.getD k 0 else acc
    let acc := if (up k).testBit y then acc &&& Uu.getD k 0 else acc
    reviseAux up Ud Uu y k acc

/-- One round of arc consistency on the masks `D` of allowed values of the points `0, …, n - 1`:
a value of `y` survives when every point above `y` allows a value above it and every point below
`y` allows a value below it. `dn b` is the mask of points below `b`. -/
def round (n : ℕ) (up dn : ℕ → ℕ) (D : List ℕ) : List ℕ :=
  let Ud := (List.range n).map fun z => bigOr dn (D.getD z 0) n
  let Uu := (List.range n).map fun z => bigOr up (D.getD z 0) n
  (List.range n).map fun y => reviseAux up Ud Uu y n (D.getD y 0)

/-- At most `r` rounds of arc consistency, stopping early at a fixed point. -/
def propagate (n : ℕ) (up dn : ℕ → ℕ) : ℕ → List ℕ → List ℕ
  | 0, D => D
  | r + 1, D =>
    let D' := round n up dn D
    if D' == D then D else propagate n up dn r D'

/-- The search: propagate, answer `true` if some point has no allowed value left, and otherwise
branch on the values of the first point with at least two allowed values. It answers `false` when
it finds a candidate map (all masks singletons) or runs out of fuel. -/
def search (n : ℕ) (up dn : ℕ → ℕ) (r : ℕ) : ℕ → List ℕ → Bool
  | 0, _ => false
  | fuel + 1, D =>
    let D := propagate n up dn r D
    (List.range n).any (fun x => D.getD x 0 == 0) ||
      match (List.range n).find? (fun x => D.getD x 0 &&& (D.getD x 0 - 1) != 0) with
      | none => false
      | some x => (List.range n).all fun v =>
          !(D.getD x 0).testBit v || search n up dn r fuel (D.set x (1 <<< v))

/-- Reading off an entry of a list built from `List.range`. -/
theorem getD_map_range {g : ℕ → ℕ} {n x : ℕ} (hx : x < n) :
    ((List.range n).map g).getD x 0 = g x := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hx]

section Soundness

variable {n : ℕ} {up dn : ℕ → ℕ} {f : ℕ → ℕ}

/-- The masks `D` allow the values of `f` on the points `0, …, n - 1`. -/
def Allows (n : ℕ) (f : ℕ → ℕ) (D : List ℕ) : Prop :=
  ∀ x < n, (D.getD x 0).testBit (f x) = true

/-- Revision keeps the value `f y` when the unions `Ud` and `Uu` contain it where relevant. -/
theorem reviseAux_testBit {Ud Uu : List ℕ} {y : ℕ}
    (hUd : ∀ z < n, (up y).testBit z = true → (Ud.getD z 0).testBit (f y) = true)
    (hUu : ∀ z < n, (up z).testBit y = true → (Uu.getD z 0).testBit (f y) = true) :
    ∀ k ≤ n, ∀ acc : ℕ, acc.testBit (f y) = true →
      (reviseAux up Ud Uu y k acc).testBit (f y) = true
  | 0, _, _, h => h
  | k + 1, hk, acc, h => by
    have hk' : k < n := hk
    refine reviseAux_testBit hUd hUu k (Nat.le_of_lt hk') _ ?_
    have h1 : (if (up y).testBit k then acc &&& Ud.getD k 0 else acc).testBit (f y) = true := by
      split
      · next hy => rw [Nat.testBit_and, h, hUd k hk' hy]; rfl
      · exact h
    split
    · next hy => rw [Nat.testBit_and, h1, hUu k hk' hy]; rfl
    · exact h1

/-- Fixing the value of a point to the value of `f` keeps the values of `f`. -/
theorem allows_set {D : List ℕ} (hD : Allows n f D) {x : ℕ} :
    Allows n f (D.set x (1 <<< f x)) := by
  intro x' hx'
  have h := hD x' hx'
  rw [List.getD_eq_getElem?_getD] at h ⊢
  rw [List.getElem?_set]
  split_ifs with h1 h2
  · subst h1
    simp [Nat.one_shiftLeft, Nat.testBit_two_pow_self]
  · subst h1
    rw [List.getElem?_eq_none (by omega)] at h
    simp at h
  · exact h

variable (hf : ∀ x < n, f x < n)
  (hmono : ∀ x < n, ∀ y < n, (up x).testBit y = true → (up (f x)).testBit (f y) = true)
  (hdn : ∀ a < n, ∀ b < n, (up a).testBit b = true → (dn b).testBit a = true)
include hf hmono hdn

/-- A round of arc consistency keeps the values of a monotone map. -/
theorem allows_round {D : List ℕ} (hD : Allows n f D) : Allows n f (round n up dn D) := by
  intro y hy
  simp only [round, getD_map_range hy]
  refine reviseAux_testBit (fun z hz h => ?_) (fun z hz h => ?_) n le_rfl _ (hD y hy)
  · rw [getD_map_range hz]
    exact testBit_bigOr dn _ _ _ (hD z hz) (hdn _ (hf y hy) _ (hf z hz) (hmono y hy z hz h)) n
      (hf z hz)
  · rw [getD_map_range hz]
    exact testBit_bigOr up _ _ _ (hD z hz) (hmono z hz y hy h) n (hf z hz)

/-- Propagation keeps the values of a monotone map. -/
theorem allows_propagate : ∀ (r : ℕ) {D : List ℕ}, Allows n f D →
    Allows n f (propagate n up dn r D)
  | 0, _, hD => hD
  | r + 1, D, hD => by
    simp only [propagate]
    split
    · exact hD
    · exact allows_propagate r (allows_round hf hmono hdn hD)

/-- Soundness of the search: a `true` answer leaves no room for a monotone map allowed by the
masks. -/
theorem search_sound (r : ℕ) : ∀ (fuel : ℕ) (D : List ℕ), search n up dn r fuel D = true →
    Allows n f D → False
  | 0, _, h, _ => by simp [search] at h
  | fuel + 1, D, h, hD => by
    have hP := allows_propagate hf hmono hdn r hD
    simp only [search, Bool.or_eq_true, List.any_eq_true, beq_iff_eq] at h
    rcases h with ⟨x, hx, h0⟩ | h
    · have := hP x (List.mem_range.mp hx)
      rw [h0] at this
      simp at this
    · split at h
      · exact absurd h (by decide)
      · next x hfind =>
        have hx : x < n := List.mem_range.mp (List.mem_of_find?_eq_some hfind)
        have hv := List.all_eq_true.mp h (f x) (List.mem_range.mpr (hf x hx))
        rw [hP x hx] at hv
        exact search_sound r fuel _ (by simpa using hv) (allows_set hP)

/-- If the search answers `true` from masks allowing every value other than the point itself,
then every monotone self-map of `0, …, n - 1` has a fixed point. -/
theorem exists_fixed_of_search (D₀ : List ℕ)
    (hinit : ∀ x < n, ∀ v < n, v ≠ x → (D₀.getD x 0).testBit v = true) (r fuel : ℕ)
    (h : search n up dn r fuel D₀ = true) : ∃ x < n, f x = x := by
  by_contra hne
  exact search_sound hf hmono hdn r fuel D₀ h fun x hx =>
    hinit x hx _ (hf x hx) fun hx' => hne ⟨x, hx, hx'⟩

end Soundness

/-! ### Connectedness in the Alexandrov topology -/

/-- A property that agrees at the two ends of each step of a walk is constant along the walk. -/
theorem iff_of_isChain {X : Type*} (R : X → X → Prop) (P : X → Prop) :
    ∀ (a : X) (l : List X), (a :: l).IsChain R →
      (∀ x ∈ a :: l, ∀ y ∈ a :: l, R x y → (P x ↔ P y)) → ∀ x ∈ a :: l, (P x ↔ P a)
  | a, [], _, _, x, hx => by
    rw [List.mem_singleton.mp hx]
  | a, b :: t, hc, hR, x, hx => by
    rw [List.isChain_cons_cons] at hc
    have hba : P b ↔ P a :=
      (hR a List.mem_cons_self b (List.mem_cons_of_mem _ List.mem_cons_self) hc.1).symm
    have ih := iff_of_isChain R P b t hc.2
      (fun x hx y hy => hR x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))
    rcases List.mem_cons.mp hx with rfl | hx
    · exact Iff.rfl
    · exact (ih x hx).trans hba

/-- A subset of a poset is preconnected in the Alexandrov topology when a walk along comparable
pairs passes through all its points and stays inside it. -/
theorem isPreconnected_of_walk {X : Type*} [PartialOrder X] (S : Set X) (l : List X)
    (hl : ∀ x ∈ S, x ∈ l) (hlS : ∀ x ∈ l, x ∈ S)
    (hc : l.IsChain fun a b => a ≤ b ∨ b ≤ a) :
    @IsPreconnected X (posetUpperSetTopology X) S := by
  intro u v hu hv hsub ⟨a, haS, hau⟩ ⟨b, hbS, hbv⟩
  have hu' : ∀ x ∈ u, ∀ y : X, x ≤ y → y ∈ u := hu
  have hv' : ∀ x ∈ v, ∀ y : X, x ≤ y → y ∈ v := hv
  by_contra hne
  have step : ∀ x ∈ S, ∀ y ∈ S, (x ≤ y ∨ y ≤ x) → x ∈ u → y ∈ u := by
    intro x hx y hy hxy hxu
    by_contra hyu
    have hyv : y ∈ v := (hsub hy).resolve_left hyu
    rcases hxy with h | h
    · exact hyu (hu' x hxu y h)
    · exact hne ⟨x, hx, hxu, hv' y hyv x h⟩
  obtain ⟨c, t, rfl⟩ : ∃ c t, l = c :: t := by
    cases l with
    | nil => exact absurd (hl a haS) List.not_mem_nil
    | cons c t => exact ⟨c, t, rfl⟩
  have hconst := iff_of_isChain _ (· ∈ u) c t hc fun x hx y hy hxy =>
    ⟨step x (hlS x hx) y (hlS y hy) hxy, step y (hlS y hy) x (hlS x hx) hxy.symm⟩
  have hbu : b ∈ u := (hconst b (hl b hbS)).mpr ((hconst a (hl a haS)).mp hau)
  exact hne ⟨b, hbS, hbu, hbv⟩

/-- A continuous self-map for the Alexandrov topology is monotone. -/
theorem monotone_of_continuous {X : Type*} [PartialOrder X] (f : X → X)
    (hf : @Continuous X X (posetUpperSetTopology X) (posetUpperSetTopology X) f) :
    Monotone f := by
  intro a b hab
  have hU : @IsOpen X (posetUpperSetTopology X) {z | f a ≤ z} := fun _ hx _ hxy => le_trans hx hxy
  have h : ∀ x ∈ f ⁻¹' {z | f a ≤ z}, ∀ y : X, x ≤ y → y ∈ f ⁻¹' {z | f a ≤ z} :=
    @Continuous.isOpen_preimage X X (posetUpperSetTopology X) (posetUpperSetTopology X) f hf _ hU
  exact h a le_rfl b hab

/-- A down-set is closed in the Alexandrov topology. -/
theorem isClosed_of_downClosed {X : Type*} [PartialOrder X] (S : Set X)
    (hS : ∀ x ∈ S, ∀ y : X, y ≤ x → y ∈ S) : @IsClosed X (posetUpperSetTopology X) S :=
  @IsClosed.mk X (posetUpperSetTopology X) S fun x hx y hxy hy => hx (hS y hy x hxy)

/-! ### The seventeen-point poset -/

/-- The masks of the up-sets of the seventeen points: bit `b` of entry `a` is set when `a ≤ b`. -/
def upTable : List ℕ :=
  [104513, 78018, 29060, 58120, 50704, 117792, 69696, 12416, 24832, 49664, 50176, 100352, 4096,
    8192, 16384, 32768, 65536]

/-- The masks of the down-sets of the seventeen points: bit `a` of entry `b` is set when
`a ≤ b`. -/
def dnTable : List ℕ :=
  [1, 2, 4, 8, 16, 32, 67, 134, 268, 536, 1072, 2081, 4295, 8590, 18236, 36409, 67683]

/-- The up-set mask of a code. -/
def upM (a : ℕ) : ℕ := upTable.getD a 0

/-- The down-set mask of a code. -/
def dnM (a : ℕ) : ℕ := dnTable.getD a 0

/-- The order of the poset on codes. -/
def leB (a b : ℕ) : Bool := (upM a).testBit b

/-- The covering pairs `(a, b)`, `a` covered by `b`: `v_i < e_i`, `v_{i+1} < e_i`, and the lower
covers of `t₀, …, t₄`. -/
def coverPairs : List (ℕ × ℕ) :=
  [(0, 6), (1, 6), (1, 7), (2, 7), (2, 8), (3, 8), (3, 9), (4, 9), (4, 10), (5, 10), (5, 11),
    (0, 11), (6, 12), (7, 12), (7, 13), (8, 13), (8, 14), (9, 14), (10, 14), (9, 15), (10, 15),
    (11, 15), (11, 16), (6, 16)]

/-- The order is the one generated by `coverPairs` (chains have length at most two). -/
theorem leB_iff_covers : ∀ a b : Fin 17, leB a.val b.val = true ↔
    (a = b ∨ (a.val, b.val) ∈ coverPairs ∨
      ∃ c : Fin 17, (a.val, c.val) ∈ coverPairs ∧ (c.val, b.val) ∈ coverPairs) := by
  decide

/-- `leB` is reflexive on the points of the poset. -/
theorem leB_refl : ∀ a : Fin 17, leB a.val a.val = true := by decide

/-- `leB` is transitive on the points of the poset. -/
theorem leB_trans : ∀ a b c : Fin 17,
    leB a.val b.val = true → leB b.val c.val = true → leB a.val c.val = true := by
  decide

/-- `leB` is antisymmetric on the points of the poset. -/
theorem leB_antisymm : ∀ a b : Fin 17, leB a.val b.val = true → leB b.val a.val = true → a = b := by
  decide

/-- `dnM` is the transpose of `upM`. -/
theorem dnM_spec : ∀ a b : Fin 17, leB a.val b.val = true → (dnM b.val).testBit a.val = true := by
  decide

/-- The seventeen-point poset. -/
def W : Type := Fin 17

/-- The point of `Fin 17` underlying a point of `W`. -/
def toFin (x : W) : Fin 17 := x

/-- The point of `W` with a given code. -/
def pt (k : Fin 17) : W := k

/-- The code of a point of `W`. -/
def code (x : W) : ℕ := (toFin x).val

instance : DecidableEq W := inferInstanceAs (DecidableEq (Fin 17))

instance : Fintype W := inferInstanceAs (Fintype (Fin 17))

instance : PartialOrder W where
  le a b := leB (code a) (code b) = true
  le_refl a := leB_refl (toFin a)
  le_trans a b c := leB_trans (toFin a) (toFin b) (toFin c)
  le_antisymm a b := leB_antisymm (toFin a) (toFin b)

instance : DecidableRel (α := W) (· ≤ ·) := fun a b =>
  inferInstanceAs (Decidable (leB (code a) (code b) = true))

/-- The initial masks: every point allows every value except itself. -/
def initMasks : List ℕ := (List.range 17).map fun x => 2 ^ 17 - 1 - 2 ^ x

/-- The initial masks allow every value other than the point itself. -/
theorem initMasks_spec : ∀ x v : Fin 17, v ≠ x → (initMasks.getD x.val 0).testBit v.val = true := by
  decide

/-- The search closes every branch: no fixed-point-free monotone self-map exists. -/
theorem check : search 17 upM dnM 30 18 initMasks = true := by decide +kernel

/-- The seventeen-point poset has the fixed point property for monotone self-maps. -/
theorem exists_fixed (f : W → W) (hf : Monotone f) : ∃ x, f x = x := by
  let F : ℕ → ℕ := fun k => if h : k < 17 then code (f (pt ⟨k, h⟩)) else 0
  have hF : ∀ k (h : k < 17), F k = code (f (pt ⟨k, h⟩)) := fun k h => by
    simp only [F, h, ↓reduceDIte]
  obtain ⟨k, hk, hfix⟩ := exists_fixed_of_search (n := 17) (up := upM) (dn := dnM) (f := F)
    (fun x hx => by rw [hF x hx]; exact (toFin _).isLt)
    (fun x hx y hy hxy => by
      rw [hF x hx, hF y hy]
      exact hf (a := (pt ⟨x, hx⟩)) (b := (pt ⟨y, hy⟩)) hxy)
    (fun a ha b hb h => dnM_spec ⟨a, ha⟩ ⟨b, hb⟩ h)
    initMasks (fun x hx v hv hvx => initMasks_spec ⟨x, hx⟩ ⟨v, hv⟩ fun h => hvx (by
      simpa using congrArg Fin.val h)) 30 18 check
  rw [hF k hk] at hfix
  exact ⟨(pt ⟨k, hk⟩), Fin.ext hfix⟩

/-- The seventeen-point poset has the fixed point property in its Alexandrov topology. -/
theorem hasFixedPointProperty : @HasFixedPointProperty W (posetUpperSetTopology W) :=
  fun f hf => exists_fixed f (monotone_of_continuous f hf)

/-- The codes of `A = ↓{t₄, t₀, t₁}`. -/
def listA : List ℕ := [0, 1, 2, 3, 5, 6, 7, 8, 11, 12, 13, 16]

/-- The codes of `B = ↓{t₂, t₃}`. -/
def listB : List ℕ := [0, 2, 3, 4, 5, 8, 9, 10, 11, 14, 15]

/-- The down-set `A = ↓{t₄, t₀, t₁}`. -/
abbrev setA : Set W := {x | code x ∈ listA}

/-- The down-set `B = ↓{t₂, t₃}`. -/
abbrev setB : Set W := {x | code x ∈ listB}

/-- The up-set of the piece `{v₂, e₂, v₃}` of `A ∩ B`. -/
abbrev setU : Set W := {x | code x ∈ [2, 3, 7, 8, 9, 12, 13, 14, 15]}

/-- The up-set of the piece `{v₅, e₅, v₀}` of `A ∩ B`. -/
abbrev setV : Set W := {x | code x ∈ [0, 5, 6, 10, 11, 12, 14, 15, 16]}

/-- `A` is the down-set of `t₄, t₀, t₁`. -/
theorem setA_eq : ∀ x : W, x ∈ setA ↔ (x ≤ (pt 16) ∨ x ≤ (pt 12) ∨
    x ≤ (pt 13)) := by
  decide

/-- `B` is the down-set of `t₂, t₃`. -/
theorem setB_eq : ∀ x : W, x ∈ setB ↔ (x ≤ (pt 14) ∨ x ≤ (pt 15)) := by
  decide

/-- `A` is a down-set. -/
theorem setA_downClosed : ∀ x ∈ setA, ∀ y : W, y ≤ x → y ∈ setA := by decide

/-- `B` is a down-set. -/
theorem setB_downClosed : ∀ x ∈ setB, ∀ y : W, y ≤ x → y ∈ setB := by decide

/-- `A` and `B` cover the poset. -/
theorem setA_union_setB : setA ∪ setB = univ :=
  eq_univ_of_forall (by decide : ∀ x : W, x ∈ setA ∪ setB)

/-- A walk along comparable pairs through all the points of `A`. -/
def walkA : List W := [5, 11, 0, 6, 1, 7, 2, 8, 3, 8, 13, 7, 12, 6, 16].map pt

/-- A walk along comparable pairs through all the points of `B`. -/
def walkB : List W := [2, 8, 3, 9, 4, 10, 5, 11, 0, 11, 15, 9, 14].map pt

/-- `A` is connected. -/
theorem isConnected_setA : @IsConnected W (posetUpperSetTopology W) setA :=
  ⟨⟨(pt 0), by decide⟩, isPreconnected_of_walk setA walkA (by decide) (by decide)
    (by decide)⟩

/-- `B` is connected. -/
theorem isConnected_setB : @IsConnected W (posetUpperSetTopology W) setB :=
  ⟨⟨(pt 0), by decide⟩, isPreconnected_of_walk setB walkB (by decide) (by decide)
    (by decide)⟩

/-- `A ∩ B` is not connected: the up-sets of its two pieces separate it. -/
theorem not_isConnected_inter : ¬ @IsConnected W (posetUpperSetTopology W) (setA ∩ setB) := by
  intro h
  have hU : @IsOpen W (posetUpperSetTopology W) setU :=
    (by decide : ∀ x ∈ setU, ∀ y : W, x ≤ y → y ∈ setU)
  have hV : @IsOpen W (posetUpperSetTopology W) setV :=
    (by decide : ∀ x ∈ setV, ∀ y : W, x ≤ y → y ∈ setV)
  obtain ⟨x, hx, hxU, hxV⟩ := h.2 setU setV hU hV
    (fun x hx => (by decide : ∀ x : W, x ∈ setA ∩ setB → x ∈ setU ∪ setV) x hx)
    ⟨(pt 2), by decide, by decide⟩ ⟨(pt 5), by decide, by decide⟩
  exact (by decide : ∀ x : W, x ∈ setA ∩ setB → x ∈ setU → x ∉ setV) x hx hxU hxV

/-- TBE-OP-4447 (Ward, Houston Problem 39) has a negative answer: a seventeen-point poset has the
fixed point property in its Alexandrov topology but is the union of two connected closed sets
whose intersection is not connected. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetFppImpliesUnicoherent
    := by
  intro h
  exact not_isConnected_inter (h W (Finite.of_fintype W) hasFixedPointProperty setA setB
    (isClosed_of_downClosed setA setA_downClosed) isConnected_setA
    (isClosed_of_downClosed setB setB_downClosed) isConnected_setB setA_union_setB)

end TopologyByExample.OpenProblems.Solutions.TbeOp4447

end
end _Consolidated_009

-- Source: TbeOp4448.lean
section _Consolidated_010

/-!
# Two minimal relating retracts in a six-element poset

The poset has greatest element `t` and four maximal chains, namely `c < y < t`,
`d < y < t`, `c < b < t` and `d < e < t`. Both the singleton `{t}` and the three-point
set `{c, d, y}` are inclusion-minimal among images of relating retractions of the whole
poset. They have different cardinalities.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4448

private inductive Point where
  | c | d | y | b | e | t
  deriving DecidableEq, Fintype

open Point

private def below : Point → Point → Bool
  | _, .t | .c, .y | .d, .y | .c, .b | .d, .e => true
  | x, z => x == z

private instance : PartialOrder Point where
  le x z := below x z = true
  le_refl := by decide
  le_trans := by decide
  le_antisymm := by decide

private instance : DecidableRel (α := Point) (· ≤ ·) := fun x z =>
  inferInstanceAs (Decidable (below x z = true))

private def RelRetr (Y : Set Point) : Prop :=
  ∃ r : Point → Point, Monotone r ∧ (∀ z ∈ Y, r z = z) ∧ (∀ x, r x ∈ Y) ∧
    ∀ x, x ∉ Y → x ≤ r x ∨ r x ≤ x

private def Minimal (Y : Set Point) : Prop :=
  RelRetr Y ∧ ∀ Z ⊆ Y, RelRetr Z → Z = Y

private def fork : Set Point := {x | x = c ∨ x = d ∨ x = y}

private def retractFork : Point → Point
  | .c | .b => .c
  | .d | .e => .d
  | .y | .t => .y

private theorem minimalTop : Minimal {t} := by
  constructor
  · exact ⟨fun _ => t, monotone_const, fun _ hx => hx.symm, fun _ => rfl,
      fun x _ => Or.inl ((by decide : ∀ a : Point, a ≤ t) x)⟩
  · rintro Z hZ ⟨r, _, _, hr, _⟩
    have hrt : r t = t := hZ (hr t)
    exact Set.Subset.antisymm hZ (Set.singleton_subset_iff.mpr (hrt ▸ hr t))

private theorem minimalFork : Minimal fork := by
  constructor
  · refine ⟨retractFork, ?_, ?_, ?_, ?_⟩
    · exact (by decide : ∀ u v : Point, u ≤ v → retractFork u ≤ retractFork v)
    · intro x hx
      rcases hx with rfl | rfl | rfl <;> rfl
    · intro x
      cases x <;> simp [retractFork, fork]
    · intro x _
      exact (by decide : ∀ a : Point, a ≤ retractFork a ∨ retractFork a ≤ a) x
  · rintro Z hZ ⟨r, hmono, hfix, hr, hrel⟩
    have hc : c ∈ Z := by
      have h := hrel b (fun hz => (by decide : ¬ (b = c ∨ b = d ∨ b = y)) (hZ hz))
      have : r b = c := by
        exact (by decide : ∀ z : Point, (z = c ∨ z = d ∨ z = y) →
          (b ≤ z ∨ z ≤ b) → z = c) _ (hZ (hr b)) h
      exact this ▸ hr b
    have hd : d ∈ Z := by
      have h := hrel e (fun hz => (by decide : ¬ (e = c ∨ e = d ∨ e = y)) (hZ hz))
      have : r e = d := by
        exact (by decide : ∀ z : Point, (z = c ∨ z = d ∨ z = y) →
          (e ≤ z ∨ z ≤ e) → z = d) _ (hZ (hr e)) h
      exact this ▸ hr e
    have hct : c ≤ r t := hfix c hc ▸ hmono (show c ≤ t by decide)
    have hdt : d ≤ r t := hfix d hd ▸ hmono (show d ≤ t by decide)
    have hyt : r t = y := by
      exact (by decide : ∀ z : Point, (z = c ∨ z = d ∨ z = y) →
        c ≤ z → d ≤ z → z = y) _ (hZ (hr t)) hct hdt
    apply Set.Subset.antisymm hZ
    rintro x (rfl | rfl | rfl)
    · exact hc
    · exact hd
    · exact hyt ▸ hr t

/-- The six-point poset has nonisomorphic minimal relating retracts of sizes one and three. -/
theorem disproved : ¬ HoustonAndNadlerContinua.WardFinitePosetUniqueMinimalRelatingRetract := by
  intro h
  obtain ⟨f⟩ := h Point inferInstance ⟨t⟩ {t} fork minimalTop minimalFork
  let a : fork := ⟨c, Or.inl rfl⟩
  let b' : fork := ⟨d, Or.inr (Or.inl rfl)⟩
  have hab := f.symm.injective (Subsingleton.elim (f.symm a) (f.symm b'))
  exact (by decide : c ≠ d) (congrArg Subtype.val hab)

end TopologyByExample.OpenProblems.Solutions.TbeOp4448

end
end _Consolidated_010

-- Source: TbeOp0920.lean
section _Consolidated_011

/-!
# TBE-OP-0920: a metric simple closed curve whose semispan exceeds its span

We disprove `HoustonAndNadlerContinua.LelekSimpleClosedCurveSpanEqualsSemiSpan`, the question
attributed to Lelek (Houston Problem Book, Problem 201) whether every metric simple closed curve
`C` satisfies `σ(C) = σ₀(C)`, where the span `σ` uses connected relations with equal projections
and the semispan `σ₀` connected relations whose first projection lies in the second.

On the circle `ℝ / ℤ` the arc `K = {(red t, blue t)}` has second projection the whole circle,
first projection missing `0`, and is disjoint from its transpose (`CircleArc`).
`TbeOp0920.realize_relation` gives a compatible metric whose pairs at distance at least `r` are
exactly the pairs of `K` and their reversals, so `K` witnesses semispan at least `r`.
By `TbeOp0920.orientation_threshold` there is `δ < r` such that every connected relation at
distance at least `δ` misses `0` in one projection. A relation with equal projections then lies
over the arc obtained by cutting the circle at `0`, and an arc has span zero (`no_span_off_cut`).

The metric is not induced by an embedding in the plane; the formal statement and the catalogue
quantify over all compatible metrics. The question for planar curves with the Euclidean metric,
which the later literature on spans of simple closed curves studies, is not addressed here. The
printed problem was not read. Hoehn and Karassev, *Equivalent metrics and the spans of
graphs*, Colloq. Math. 114 (2009), Example 6.3, give the same strict inequality. Their
Theorem 3.2 also prescribes distances on closed relations.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

local notation "S" => AddCircle (1 : ℝ)

private theorem no_span_off_cut {Z : Set (S × S)} (hc : IsCompact Z) (hz : IsConnected Z)
    (heq : Prod.fst '' Z = Prod.snd '' Z) (hcut : ∀ p ∈ Z, p.1 ≠ 0 ∧ p.2 ≠ 0)
    (hd : ∀ p ∈ Z, p.1 ≠ p.2) : False := by
  let e := AddCircle.equivIco (1 : ℝ) 0
  let a (x : S) : ℝ := (e x).val
  have hi : Function.Injective a := fun _ _ h => e.injective (Subtype.ext h)
  have ha (x : S) (hx : x ≠ 0) : ContinuousAt a x :=
    continuousAt_subtypeVal.comp (AddCircle.continuousAt_equivIco 1 0 (by simpa using hx))
  have h₁ : ContinuousOn (fun p : S × S => a p.1) Z := fun p hp =>
    ((ha _ (hcut p hp).1).comp continuous_fst.continuousAt).continuousWithinAt
  have h₂ : ContinuousOn (fun p : S × S => a p.2) Z := fun p hp =>
    ((ha _ (hcut p hp).2).comp continuous_snd.continuousAt).continuousWithinAt
  have hne (p) (hp : p ∈ Z) : a p.1 - a p.2 ≠ 0 := sub_ne_zero.mpr (hi.ne (hd p hp))
  rcases hz.isPreconnected.mapsTo_Ioi_or_Iio (h₁.sub h₂) hne with hpos | hneg
  · obtain ⟨p, hp, hmax⟩ := hc.exists_isMaxOn hz.nonempty h₁
    have hmem : p.1 ∈ Prod.snd '' Z := heq ▸ mem_image_of_mem Prod.fst hp
    obtain ⟨q, hq, hqp⟩ := hmem
    have hs : 0 < a q.1 - a q.2 := hpos hq
    rw [hqp] at hs
    exact (hmax hq).not_gt (sub_pos.mp hs)
  · obtain ⟨p, hp, hmax⟩ := hc.exists_isMaxOn hz.nonempty h₂
    have hmem : p.2 ∈ Prod.fst '' Z := heq.symm ▸ mem_image_of_mem Prod.snd hp
    obtain ⟨q, hq, hqp⟩ := hmem
    have hs : a q.1 - a q.2 < 0 := hneg hq
    rw [hqp] at hs
    exact (hmax hq).not_gt (sub_neg.mp hs)

/-- Lelek's equality fails for the compatible metric defined by the directed arc in the torus. -/
theorem disproved : ¬ LelekSimpleClosedCurveSpanEqualsSemiSpan := by
  intro H
  let K := range (fun t : unitInterval => (red t, blue t))
  have hK := isCompact_range (continuous_red.prodMk continuous_blue)
  have hne : K.Nonempty := range_nonempty _
  have hdg : ∀ p ∈ K, p.1 ≠ p.2 := by rintro _ ⟨t, rfl⟩; exact red_ne_blue t
  have hrev : ∀ p ∈ K, p.swap ∉ K := by
    rintro _ ⟨s, rfl⟩ ⟨t, he⟩
    exact no_swap t s ⟨congrArg Prod.fst he, congrArg Prod.snd he⟩
  have hmiss : ∀ p ∈ K, p.1 ≠ 0 := by rintro _ ⟨t, rfl⟩; exact red_ne_zero t
  obtain ⟨Y, _, e, r, hr, he⟩ := realize_relation K hK hne hdg
  let g (p : S × S) := dist (e p.1) (e p.2)
  have hg : Continuous g := (e.continuous.comp continuous_fst).dist
    (e.continuous.comp continuous_snd)
  obtain ⟨δ, hδ, hδ', hone⟩ := orientation_threshold K hK 0 hmiss hrev g hg hr
    (fun p => (he p.1 p.2).mp)
  have hsemi : HasSemiSpanGe Y r := by
    let k (t : unitInterval) := (e (red t), e (blue t))
    have hc : IsConnected (range k) :=
      isConnected_range ((e.continuous.comp continuous_red).prodMk
        (e.continuous.comp continuous_blue))
    refine ⟨range k, hc, hc.nonempty, ?_, ?_⟩
    · rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
      obtain ⟨s, hs⟩ := surjective_blue (red t)
      exact ⟨k s, mem_range_self _, congrArg e hs⟩
    · rintro _ ⟨t, rfl⟩
      exact (he _ _).mpr (Or.inl (mem_range_self t))
  obtain ⟨R, hR, -, hRproj, hRdist⟩ := H Y
    ⟨e.symm.trans (AddCircle.homeomorphCircle one_ne_zero)⟩ r hr hsemi δ hδ hδ'
  let back (p : Y × Y) := (e.symm p.1, e.symm p.2)
  let Z := closure (back '' R)
  have hconn : IsConnected Z := (hR.image back
    ((e.symm.continuous.comp continuous_fst).prodMk
      (e.symm.continuous.comp continuous_snd)).continuousOn).closure
  have heq : Prod.fst '' Z = Prod.snd '' Z := by
    dsimp only [Z]
    rw [← isClosedMap_fst_of_compactSpace.closure_image_eq_of_continuous continuous_fst,
      ← isClosedMap_snd_of_compactSpace.closure_image_eq_of_continuous continuous_snd]
    congr 1
    calc
      _ = e.symm '' (Prod.fst '' R) := by simp [back, image_image]
      _ = e.symm '' (Prod.snd '' R) := by rw [hRproj]
      _ = _ := by simp [back, image_image]
  have hsep : Z ⊆ {p | δ ≤ g p} := by
    apply closure_minimal _ (isClosed_le continuous_const hg)
    rintro _ ⟨p, hp, rfl⟩
    simpa only [mem_ofPred_eq, back, g, e.apply_symm_apply] using hRdist p hp
  have hdiag (p) (hp : p ∈ Z) : p.1 ≠ p.2 := by
    intro he
    have hle := hsep hp
    change δ ≤ dist (e p.1) (e p.2) at hle
    rw [he, dist_self] at hle
    exact hδ.not_ge hle
  apply no_span_off_cut isClosed_closure.isCompact hconn heq _ hdiag
  rcases hone Z hconn.isPreconnected (fun _ hp => hsep hp) with h | h
  · intro p hp
    obtain ⟨q, hq, eq⟩ := heq.symm ▸ mem_image_of_mem Prod.snd hp
    exact ⟨h p hp, eq ▸ h q hq⟩
  · intro p hp
    obtain ⟨q, hq, eq⟩ := heq ▸ mem_image_of_mem Prod.fst hp
    exact ⟨eq ▸ h q hq, h p hp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0920

end
end _Consolidated_011

-- Source: TbeOp2472.lean
section _Consolidated_012

/-!
# TBE-OP-2472: a metric simple triod whose surjective semispan exceeds its surjective span

We disprove `HoustonAndNadlerContinua.LelekSimpleTriodSurjectiveSpanEqualsSurjectiveSemiSpan`,
the question attributed to Lelek (Houston Problem Book, Problem 83, part 4) whether every metric
simple triod `T` satisfies `σ*(T) = σ₀*(T)`.

`TbeOp2472.triod_relation` gives a continuum `K` in the square of the standard triod, a union of
thirteen products of segments, whose second projection is the whole triod, whose first
projection misses the top endpoint `o`, and which is disjoint from its transpose. The metric of
`TbeOp0920.realize_relation` (shared with TBE-OP-0920) makes `K` and its transpose the pairs at
maximal distance `r`, so `K` witnesses surjective semispan at least `r`, while by
`TbeOp0920.orientation_threshold` every connected relation at distance at least some `δ < r`
misses `o` in one projection and so cannot have both projections onto.

The metric is not induced by the planar embedding of the triod; the formal statement and the
catalogue quantify over all compatible metrics. The printed problem was not read. Hoehn and
Karassev, *Equivalent metrics and the spans of graphs*, Colloq. Math. 114 (2009), Example 6.5,
give the same strict inequality.
See their Theorem 3.2 for a related way to prescribe distances on closed relations.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2472

private theorem compact_triod : IsCompact simpleTriodSet := by
  have he : simpleTriodSet = (Icc (0 : ℝ) 1 ×ˢ {0}) ∪
      (Icc (-1 : ℝ) 0 ×ˢ {0}) ∪ ({0} ×ˢ Icc (0 : ℝ) 1) := by
    ext p
    simp [simpleTriodSet, and_assoc, or_assoc]
  rw [he]
  exact ((isCompact_Icc.prod isCompact_singleton).union
    (isCompact_Icc.prod isCompact_singleton)).union (isCompact_singleton.prod isCompact_Icc)

/-- A compatible metric on a simple triod gives strictly larger surjective semispan than span
with both projections surjective. -/
theorem disproved : ¬ LelekSimpleTriodSurjectiveSpanEqualsSurjectiveSemiSpan := by
  intro H
  let : CompactSpace simpleTriodSet := isCompact_iff_compactSpace.mp compact_triod
  obtain ⟨K, o, hK, hconn, hblue, hmiss, hrev⟩ := triod_relation
  have hd (p) (hp : p ∈ K) : p.1 ≠ p.2 := by
    obtain ⟨x, y⟩ := p
    change x ≠ y
    rintro rfl
    exact hrev _ hp hp
  obtain ⟨Y, _, e, r, hr, he⟩ := TbeOp0920.realize_relation K hK hconn.nonempty hd
  let g (p : simpleTriodSet × simpleTriodSet) := dist (e p.1) (e p.2)
  have hg : Continuous g := (e.continuous.comp continuous_fst).dist
    (e.continuous.comp continuous_snd)
  obtain ⟨δ, hδ, hδr, hside⟩ := TbeOp0920.orientation_threshold K hK o hmiss hrev g hg hr
    (fun p => (he p.1 p.2).mp)
  let E := e.prodCongr e
  have hsemi : HasSurjSemiSpanGe Y r := by
    have hc := hconn.image E E.continuous.continuousOn
    refine ⟨E '' K, hc, hc.nonempty, eq_univ_of_forall (fun y => ?_), ?_⟩
    · obtain ⟨x, hx⟩ := hblue (e.symm y)
      exact ⟨E (x, e.symm y), mem_image_of_mem E hx, e.apply_symm_apply y⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact (he p.1 p.2).mpr (Or.inl hp)
  obtain ⟨Z, hc, -, hfst, hsnd, hsep⟩ := H Y ⟨e.symm⟩ r hr hsemi δ hδ hδr
  have hZ := (hc.image E.symm E.symm.continuous.continuousOn).isPreconnected
  have hdZ : ∀ p ∈ E.symm '' Z, δ ≤ g p := by
    rintro _ ⟨q, hq, rfl⟩
    simpa [g, E] using hsep q hq
  rcases hside _ hZ hdZ with h | h
  · obtain ⟨q, hq, hqo⟩ := eq_univ_iff_forall.mp hfst (e o)
    apply h _ (mem_image_of_mem E.symm hq)
    exact e.symm_apply_eq.mpr hqo
  · obtain ⟨q, hq, hqo⟩ := eq_univ_iff_forall.mp hsnd (e o)
    apply h _ (mem_image_of_mem E.symm hq)
    exact e.symm_apply_eq.mpr hqo

end TopologyByExample.OpenProblems.Solutions.TbeOp2472

end
end _Consolidated_012

-- Source: TbeOp3608/Restriction.lean
section _Consolidated_013

/-!
# Subcontinua with connected full preimage

A nonempty connected subset of a circle invariant under the antipodal map is the whole
circle. Applied to the two coordinate projections of a full preimage in the grid cover,
this forces a closed subset of the base to contain both complete coordinate circles.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

private theorem real_point {w : Circle} (h : (w : ℂ).im = 0) : w = 1 ∨ w = -1 := by
  have hinv : w⁻¹ = w := by
    apply Circle.coe_injective
    rw [Circle.coe_inv_eq_conj]
    exact Complex.ext (by simp) (by simp [h])
  have hs : w ^ 2 = (1 : Circle) ^ 2 := by
    calc
      w ^ 2 = w⁻¹ * w := by rw [hinv, pow_two]
      _ = 1 ^ 2 := by simp
  exact circle_square_eq.mp hs

private theorem antipodal_eq_univ {S : Set Circle} (hS : IsConnected S)
    (hneg : ∀ x ∈ S, -x ∈ S) : S = univ := by
  apply eq_univ_of_forall
  intro v
  let f (x : Circle) := ((x / v : Circle) : ℂ).im
  have hf : Continuous f :=
    Complex.continuous_im.comp (continuous_subtypeVal.comp (continuous_id.div_const v))
  have hn (x : Circle) : f (-x) = -f x := by simp [f, neg_div]
  obtain ⟨x, hx⟩ := hS.1
  have hz : (0 : ℝ) ∈ f '' S := by
    rcases le_total (f x) 0 with hx₀ | hx₀
    · exact hS.2.intermediate_value hx (hneg x hx) hf.continuousOn
        ⟨hx₀, by rwa [hn, neg_nonneg]⟩
    · exact hS.2.intermediate_value (hneg x hx) hx hf.continuousOn
        ⟨by rwa [hn, neg_nonpos], hx₀⟩
  obtain ⟨z, hzS, hz⟩ := hz
  rcases real_point hz with hpos | hminus
  · exact (div_eq_one.mp hpos) ▸ hzS
  · have h : z = -v := by simpa using (div_eq_iff_eq_mul.mp hminus)
    simpa [h] using hneg z hzS

private theorem full_image {K : Set ↥cross} (hc : IsConnected (cover ⁻¹' K))
    (p : ↥grid → Circle) (hp : Continuous p)
    (hf : ∀ x ∈ cover ⁻¹' K, ∃ z ∈ cover ⁻¹' K, p z = -p x) :
    p '' (cover ⁻¹' K) = univ := by
  apply antipodal_eq_univ (hc.image p hp.continuousOn)
  rintro _ ⟨x, hx, rfl⟩
  exact hf x hx

/-- A closed subset of the figure eight with connected nonempty full preimage is the
whole figure eight. -/
theorem base_eq_univ {K : Set ↥cross} (hK : IsClosed K) (hc : IsConnected (cover ⁻¹' K)) :
    K = univ := by
  let p (x : ↥grid) := x.val.1
  let q (x : ↥grid) := x.val.2
  have hp : p '' (cover ⁻¹' K) = univ := by
    apply full_image hc p (continuous_fst.comp continuous_subtypeVal)
    intro x hx
    have he : sqMap (-x.val.1, x.val.2) = sqMap x.val := Prod.ext (by simp [sqMap, pow_two]) rfl
    let z : ↥grid := ⟨(-x.val.1, x.val.2), show sqMap _ ∈ cross from he.symm ▸ x.property⟩
    exact ⟨z, show cover z ∈ K from (show cover z = cover x from Subtype.ext he) ▸ hx, rfl⟩
  have hq : q '' (cover ⁻¹' K) = univ := by
    apply full_image hc q (continuous_snd.comp continuous_subtypeVal)
    intro x hx
    have he : sqMap (x.val.1, -x.val.2) = sqMap x.val := Prod.ext rfl (by simp [sqMap, pow_two])
    let z : ↥grid := ⟨(x.val.1, -x.val.2), show sqMap _ ∈ cross from he.symm ▸ x.property⟩
    exact ⟨z, show cover z ∈ K from (show cover z = cover x from Subtype.ext he) ▸ hx, rfl⟩
  let row (a : Circle) : ↥cross := ⟨(a, 1), Or.inr rfl⟩
  let col (a : Circle) : ↥cross := ⟨(1, a), Or.inl rfl⟩
  have rows (a : Circle) (ha : a ≠ 1) : row a ∈ K := by
    obtain ⟨v, hv⟩ := square_surjective a
    obtain ⟨u, huK, huv⟩ := hp.ge (mem_univ v)
    have h₁ : (cover u).val.1 = a := by rw [← hv, ← huv]; rfl
    have h₂ : (cover u).val.2 = 1 := (cover u).property.resolve_left (h₁ ▸ ha)
    exact (show cover u = row a from Subtype.ext (Prod.ext h₁ h₂)) ▸ huK
  have cols (a : Circle) (ha : a ≠ 1) : col a ∈ K := by
    obtain ⟨v, hv⟩ := square_surjective a
    obtain ⟨u, huK, huv⟩ := hq.ge (mem_univ v)
    have h₂ : (cover u).val.2 = a := by rw [← hv, ← huv]; rfl
    have h₁ : (cover u).val.1 = 1 := (cover u).property.resolve_right (h₂ ▸ ha)
    exact (show cover u = col a from Subtype.ext (Prod.ext h₁ h₂)) ▸ huK
  have hrow : Continuous row := (continuous_id.prodMk continuous_const).subtype_mk _
  have hd : Dense ({1}ᶜ : Set Circle) := dense_compl_singleton_iff_not_open.mpr fun h ↦ by
    have hu := (show IsClopen ({1} : Set Circle) from ⟨isClosed_singleton, h⟩).eq_univ
      (singleton_nonempty _)
    exact Circle.neg_ne_self 1 (hu.ge (mem_univ (-1)))
  have h₀ : row 1 ∈ K := closure_minimal (s := ({1}ᶜ : Set Circle)) (t := row ⁻¹' K)
    (fun a ha ↦ rows a ha) (hK.preimage hrow) (hd 1)
  apply eq_univ_of_forall
  rintro ⟨⟨a, b⟩, (ha | hb)⟩
  · change a = 1 at ha
    subst a
    by_cases hb : b = 1
    · subst b
      exact h₀
    · exact cols b hb
  · change b = 1 at hb
    subst b
    by_cases ha : a = 1
    · subst a
      exact h₀
    · exact rows a ha

end TopologyByExample.OpenProblems.Solutions.TbeOp3608

end
end _Consolidated_013

-- Source: TbeOp4004.lean
section _Consolidated_014

/-!
# TBE-OP-4004: the fixed point property is not preserved by unions of two closed sets

Ward's Problem 38 of the Houston Problem Book (as catalogued) asks, in the language of finite
partially ordered sets: if a finite poset `X` is the union of two down-sets `A` and `B` (the closed
sets of its `T₀` Alexandrov topology) such that `A`, `B` and `A ∩ B` each have the fixed point
property for order-preserving self-maps, must `X` have it? The answer is no, by H. C. Enos,
*A counterexample in finite fixed point theory*, Canad. Math. Bull. 22 (1979) 99–100, which was
read in full; Enos attributes the question, for finite topological spaces, to L. Mohler (1970).
Enos's space is the face poset of a triangulation of the `3`-sphere, and his proof is
homotopy-theoretic; the Houston book's own wording was not available, only the catalogue's.

The witness here is not Enos's. It is an eleven-point poset found by a computer search of the
agents' own and checked here by a certified backtracking search evaluated in the kernel
(`NoFpfExt`). The points are `0, …, 10` with covering relations
`0 < 5, 6`; `1 < 3, 4, 5`; `2 < 3, 4, 6`; `3 < 8, 9, 10`; `4 < 7, 8`; `5 < 7, 9, 10`;
`6 < 7, 9, 10`. The two maximal points `9` and `10` have the same down-set. Take `A = X \ {10}` and
`B = X \ {9}`. Then `A` and `B` (isomorphic by exchanging `9` and `10`) have the fixed point
property, and so does `A ∩ B`, but `X` has the fixed-point-free monotone
map `0 ↦ 2 ↦ 1 ↦ 0`, `3 ↦ 5 ↦ 6 ↦ 3`, `4, 8 ↦ 5`, `7 ↦ 9`, `9 ↔ 10`. Two further facts were
computed outside this file and are not formalized: `A ∩ B` is dismantlable, and, in keeping with
the Baclawski–Björner theorem that acyclic finite posets have the fixed point property, the order
complexes of `A` and `B` have the rational homology of a `2`-sphere. The example was not checked
by a human. Not claimed as new; the minimality of the example is not claimed either.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4004

/-- The strict up-sets of the points `0, …, 10` of the eleven-point poset. -/
def upTable : List (List ℕ) :=
  [[5, 6, 7, 9, 10], [3, 4, 5, 7, 8, 9, 10], [3, 4, 6, 7, 8, 9, 10], [8, 9, 10], [7, 8],
    [7, 9, 10], [7, 9, 10], [], [], [], []]

/-- The order relation of the eleven-point poset on codes. -/
def leB (a b : ℕ) : Bool := a == b || (upTable.getD a []).contains b

/-- `leB` is reflexive on the points of the poset. -/
theorem leB_refl : ∀ a : Fin 11, leB a.val a.val = true := by decide

/-- `leB` is transitive on the points of the poset. -/
theorem leB_trans : ∀ a b c : Fin 11,
    leB a.val b.val = true → leB b.val c.val = true → leB a.val c.val = true := by
  decide

/-- `leB` is antisymmetric on the points of the poset. -/
theorem leB_antisymm : ∀ a b : Fin 11, leB a.val b.val = true → leB b.val a.val = true → a = b := by
  decide

/-- The eleven-point poset. -/
def W : Type := Fin 11

/-- The point of `Fin 11` underlying a point of `W`. -/
def toFin (x : W) : Fin 11 := x

/-- The code of a point of `W`. -/
def code (x : W) : ℕ := (toFin x).val

instance : PartialOrder W where
  le a b := leB (code a) (code b) = true
  le_refl a := leB_refl (toFin a)
  le_trans a b c := leB_trans (toFin a) (toFin b) (toFin c)
  le_antisymm a b := leB_antisymm (toFin a) (toFin b)

/-- Distinct points of `W` have distinct codes. -/
theorem code_injective : Injective code := fun _ _ h => Fin.ext h

/-- The order of `W` is `leB` on codes. -/
theorem le_iff_leB (a b : W) : a ≤ b ↔ leB (code a) (code b) = true := Iff.rfl

/-- The down-set `A = W \ {10}`. -/
def setA : Set W := {x | code x ≠ 10}

/-- The down-set `B = W \ {9}`. -/
def setB : Set W := {x | code x ≠ 9}

/-- The point `10` is maximal. -/
theorem ten_maximal : ∀ a : Fin 11, leB 10 a.val = true → a.val = 10 := by decide

/-- The point `9` is maximal. -/
theorem nine_maximal : ∀ a : Fin 11, leB 9 a.val = true → a.val = 9 := by decide

/-- `A` is a down-set. -/
theorem setA_downClosed : ∀ x ∈ setA, ∀ y : W, y ≤ x → y ∈ setA := by
  intro x hx y hyx hy
  have h : leB 10 (code x) = true := hy ▸ hyx
  exact hx (ten_maximal (toFin x) h)

/-- `B` is a down-set. -/
theorem setB_downClosed : ∀ x ∈ setB, ∀ y : W, y ≤ x → y ∈ setB := by
  intro x hx y hyx hy
  have h : leB 9 (code x) = true := hy ▸ hyx
  exact hx (nine_maximal (toFin x) h)

/-- `A` and `B` cover `W`. -/
theorem setA_union_setB : setA ∪ setB = univ := by
  refine eq_univ_of_forall fun x => ?_
  by_cases h : code x = 10
  · exact Or.inr (show code x ≠ 9 by rw [h]; decide)
  · exact Or.inl h

/-- The codes of `A`, in the order used by the search. -/
def listA : List ℕ := [4, 1, 7, 2, 8, 3, 9, 5, 0, 6]

/-- The codes of `B`, in the order used by the search. -/
def listB : List ℕ := [4, 1, 7, 2, 8, 3, 10, 5, 0, 6]

/-- The codes of `A ∩ B`, in the order used by the search. -/
def listC : List ℕ := [4, 1, 7, 2, 8, 3, 5, 0, 6]

/-- The search finds no fixed-point-free monotone self-map of `A`. -/
theorem checkA : NoFpfExt leB listA listA [] = true := by decide +kernel

/-- The search finds no fixed-point-free monotone self-map of `B`. -/
theorem checkB : NoFpfExt leB listB listB [] = true := by decide +kernel

/-- The search finds no fixed-point-free monotone self-map of `A ∩ B`. -/
theorem checkC : NoFpfExt leB listC listC [] = true := by decide +kernel

/-- `listA` lists exactly the codes of the points of `A`. -/
theorem listA_spec : ∀ x : Fin 11, x.val ≠ 10 ↔ x.val ∈ listA := by decide

/-- `listB` lists exactly the codes of the points of `B`. -/
theorem listB_spec : ∀ x : Fin 11, x.val ≠ 9 ↔ x.val ∈ listB := by decide

/-- `listC` lists exactly the codes of the points of `A ∩ B`. -/
theorem listC_spec : ∀ x : Fin 11, (x.val ≠ 10 ∧ x.val ≠ 9) ↔ x.val ∈ listC := by decide

/-- A code below `11` is the code of a point of `W`. -/
theorem lt_eleven_of_mem {l : List ℕ} (hl : ∀ n ∈ l, n < 11) {n : ℕ} (hn : n ∈ l) :
    ∃ x : W, code x = n :=
  ⟨(⟨n, hl n hn⟩ : Fin 11), rfl⟩

/-- `A` has the fixed point property. -/
theorem fpp_setA (f : ↥setA → ↥setA) (hf : Monotone f) : ∃ x, f x = x := by
  refine fixedPoint_of_noFpfExt code code_injective leB le_iff_leB setA listA ?_
    (fun x hx => (listA_spec (toFin x)).mp hx) checkA f hf
  intro n hn
  obtain ⟨x, rfl⟩ := lt_eleven_of_mem (by decide) hn
  exact ⟨x, (listA_spec (toFin x)).mpr hn, rfl⟩

/-- `B` has the fixed point property. -/
theorem fpp_setB (f : ↥setB → ↥setB) (hf : Monotone f) : ∃ x, f x = x := by
  refine fixedPoint_of_noFpfExt code code_injective leB le_iff_leB setB listB ?_
    (fun x hx => (listB_spec (toFin x)).mp hx) checkB f hf
  intro n hn
  obtain ⟨x, rfl⟩ := lt_eleven_of_mem (by decide) hn
  exact ⟨x, (listB_spec (toFin x)).mpr hn, rfl⟩

/-- `A ∩ B` has the fixed point property. -/
theorem fpp_setC (f : ↥(setA ∩ setB) → ↥(setA ∩ setB)) (hf : Monotone f) : ∃ x, f x = x := by
  refine fixedPoint_of_noFpfExt code code_injective leB le_iff_leB (setA ∩ setB) listC ?_
    (fun x hx => (listC_spec (toFin x)).mp hx) checkC f hf
  intro n hn
  obtain ⟨x, rfl⟩ := lt_eleven_of_mem (by decide) hn
  exact ⟨x, (listC_spec (toFin x)).mpr hn, rfl⟩

/-- The fixed-point-free monotone self-map of the eleven-point poset, on `Fin 11`. -/
def gFin : Fin 11 → Fin 11 := ![2, 0, 1, 5, 5, 6, 3, 9, 5, 10, 9]

/-- `gFin` is monotone for `leB`. -/
theorem gFin_mono : ∀ a b : Fin 11,
    leB a.val b.val = true → leB (gFin a).val (gFin b).val = true := by
  decide

/-- `gFin` has no fixed point. -/
theorem gFin_ne : ∀ a : Fin 11, gFin a ≠ a := by decide

/-- The fixed-point-free monotone self-map of `W`. -/
def g (x : W) : W := gFin (toFin x)

/-- `g` is monotone. -/
theorem g_monotone : Monotone g := fun a b h => gFin_mono (toFin a) (toFin b) h

/-- `g` has no fixed point. -/
theorem g_ne (x : W) : g x ≠ x := gFin_ne (toFin x)

/-- TBE-OP-4004 (Ward, Houston Problem 38) has a negative answer: an eleven-point poset is the
union of two down-sets which, together with their intersection, have the fixed point property,
yet it has a fixed-point-free order-preserving self-map. The answer is due to H. C. Enos (1979),
with a different, much larger example; this witness was found by a computer search. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetClosedUnionFpp := by
  intro h
  obtain ⟨x, hx⟩ := h W setA setB (Finite.of_fintype (Fin 11)) setA_downClosed setB_downClosed
    setA_union_setB fpp_setA fpp_setB fpp_setC g g_monotone
  exact g_ne x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4004

end
end _Consolidated_014

-- Source: TbeOp4204/Continuum.lean
section _Consolidated_015

/-!
# A disc with a spiral: a non-circular arcwise connected continuum with a free arc

For the space `X = D ∪ S` of `TbeOp4204.Space` we show:

* `X` is a metric continuum: compact (closed and bounded), connected (`D` and `S` are connected and
  share the centre), Hausdorff, metrizable and nondegenerate;
* `X` is arcwise connected: every point is joined to the centre by a segment of `D` or by an initial
  piece of the spiral;
* `X` has a free arc, the piece `γ [1, 2]` of the spiral: its interior is cut out of `X` by the open
  conditions `0 < x` and `ρ 1 < ‖z‖ < ρ 2`;
* `X` is not homeomorphic to the circle: removing the two boundary points `(±1, 0)` of the disc
  leaves `X` connected (the punctured disc is star-shaped about the centre), whereas removing any
  two points disconnects the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-! ### Basic membership facts -/

theorem zero_mem_D : (0 : E) ∈ D := by simp [D]

theorem zero_mem_XS : (0 : E) ∈ XS := Or.inl zero_mem_D

theorem gam_mem_XS {t : ℝ} (ht : 0 ≤ t) : gam t ∈ XS := Or.inr ⟨t, ht, rfl⟩

/-- The centre of the disc as a point of `X`. -/
def c0 : X := ⟨0, zero_mem_XS⟩

/-- The spiral as a map into `X` (for `t ≥ 0`). -/
def gamX (t : ℝ) (ht : 0 ≤ t) : X := ⟨gam t, gam_mem_XS ht⟩

theorem isConnected_D : IsConnected D := by
  have h : D = (fun z : ℂ ↦ ((z, 0) : E)) '' closedBall 0 1 := by
    ext ⟨z, x⟩
    simp only [D, mem_ofPred_eq, mem_image, mem_closedBall, dist_zero_right, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, rfl⟩; exact ⟨z, h1, rfl, rfl⟩
    · rintro ⟨w, hw, rfl, rfl⟩; exact ⟨hw, rfl⟩
  rw [h]
  exact ((convex_closedBall (0 : ℂ) 1).isConnected (nonempty_closedBall.2 (by norm_num))).image _
    (by fun_prop)

theorem isConnected_S : IsConnected S :=
  isConnected_Ici.image _ continuous_gam.continuousOn

theorem isConnected_XS : IsConnected XS := by
  refine isConnected_D.union ?_ isConnected_S
  exact ⟨0, zero_mem_D, 0, mem_Ici.2 le_rfl, gam_zero⟩

instance : ConnectedSpace X := isConnected_iff_connectedSpace.1 isConnected_XS

theorem one_mem_XS : ((1 : ℂ), (0 : ℝ)) ∈ XS := Or.inl ⟨by simp, rfl⟩

theorem neg_one_mem_XS : ((-1 : ℂ), (0 : ℝ)) ∈ XS := Or.inl ⟨by simp, rfl⟩

instance : Nontrivial X :=
  ⟨⟨c0, ⟨((1 : ℂ), (0 : ℝ)), one_mem_XS⟩, fun h ↦ by
    have := congrArg (fun p : X ↦ (p : E).1) h
    simp [c0] at this⟩⟩

/-- `X` is a metric continuum. -/
theorem isMetricContinuum_X : IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-! ### Arc connectedness -/

theorem arcJoined_c0_D (p : X) (hp : (p : E) ∈ D) : ArcJoined c0 p := by
  refine arcJoined_of_segment_subset (s := XS) (x := c0) (y := p) ?_
  intro q hq
  rw [segment_eq_image'] at hq
  obtain ⟨t, ⟨ht0, ht1⟩, rfl⟩ := hq
  left
  change ‖((0 : E) + t • ((p : E) - 0)).1‖ ≤ 1 ∧ ((0 : E) + t • ((p : E) - 0)).2 = 0
  simp only [zero_add, sub_zero, Prod.smul_fst, Prod.smul_snd, hp.2, smul_zero, and_true]
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht0]
  nlinarith [hp.1, norm_nonneg (p : E).1]

theorem arcJoined_c0_gam {t : ℝ} (ht : 0 ≤ t) : ArcJoined c0 (gamX t ht) := by
  intro hne
  have ht' : 0 < t := by
    rcases eq_or_lt_of_le ht with h | h
    · subst h; exact (hne (Subtype.ext (by simp [c0, gamX, gam_zero]))).elim
    · exact h
  let q : Path c0 (gamX t ht) :=
    { toFun := fun u ↦ ⟨gam (u * t), gam_mem_XS (mul_nonneg u.property.1 ht)⟩
      continuous_toFun := by
        refine Continuous.subtype_mk ?_ _
        exact continuous_gam.comp (continuous_subtypeVal.mul continuous_const)
      source' := Subtype.ext (by simp [c0, gam_zero])
      target' := Subtype.ext (by simp [gamX]) }
  refine ⟨q, fun u v h ↦ ?_⟩
  have h' : gam (u * t) = gam (v * t) := congrArg Subtype.val h
  have := gam_injOn (mem_Ici.2 (mul_nonneg u.property.1 ht))
    (mem_Ici.2 (mul_nonneg v.property.1 ht)) h'
  exact Subtype.ext (mul_right_cancel₀ ht'.ne' this)

theorem arcJoined_c0 (p : X) : ArcJoined c0 p := by
  rcases p.property with hp | ⟨t, ht, hpt⟩
  · exact arcJoined_c0_D p hp
  · have : p = gamX t ht := Subtype.ext hpt.symm
    rw [this]; exact arcJoined_c0_gam ht

instance : InjectivelyPathConnectedSpace X :=
  ⟨fun x y ↦ ((arcJoined_c0 x).symm.trans (arcJoined_c0 y))⟩

/-! ### A free arc -/

/-- The free arc `u ↦ γ (1 + u)`. -/
def freeArc (u : unitInterval) : X :=
  gamX (1 + u) (by linarith [u.property.1])

theorem continuous_freeArc : Continuous freeArc := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_gam.comp (continuous_const.add continuous_subtypeVal)

theorem injective_freeArc : Function.Injective freeArc := by
  intro u v h
  have h' : gam (1 + u) = gam (1 + v) := congrArg Subtype.val h
  have := gam_injOn (mem_Ici.2 (by linarith [u.property.1]))
    (mem_Ici.2 (by linarith [v.property.1])) h'
  exact Subtype.ext (by linarith)

theorem isEmbedding_freeArc : Topology.IsEmbedding freeArc :=
  (continuous_freeArc.isClosedEmbedding injective_freeArc).isEmbedding

theorem freeArc_image_open :
    IsOpen (freeArc '' {t : unitInterval | 0 < (t : ℝ) ∧ (t : ℝ) < 1}) := by
  have hV : IsOpen {p : E | 0 < p.2 ∧ rho 1 < ‖p.1‖ ∧ ‖p.1‖ < rho 2} :=
    (isOpen_lt continuous_const continuous_snd).inter
      ((isOpen_lt continuous_const (continuous_norm.comp continuous_fst)).inter
        (isOpen_lt (continuous_norm.comp continuous_fst) continuous_const))
  convert hV.preimage continuous_subtypeVal using 1
  ext p
  simp only [mem_image, mem_ofPred_eq, mem_preimage]
  constructor
  · rintro ⟨u, ⟨hu0, hu1⟩, rfl⟩
    have h1 : (0 : ℝ) ≤ 1 + u := by linarith
    refine ⟨sig_pos (by linarith), ?_, ?_⟩
    · change rho 1 < ‖(gam (1 + u)).1‖
      rw [norm_gam_fst h1]; exact rho_strictMono (by linarith)
    · change ‖(gam (1 + u)).1‖ < rho 2
      rw [norm_gam_fst h1]; exact rho_strictMono (by linarith)
  · rintro ⟨h0, h1, h2⟩
    rcases p.property with hp | ⟨t, ht, hpt⟩
    · exact absurd hp.2 h0.ne'
    · rw [← hpt, norm_gam_fst ht] at h1 h2
      have a := rho_strictMono.lt_iff_lt.1 h1
      have b := rho_strictMono.lt_iff_lt.1 h2
      refine ⟨⟨t - 1, by linarith, by linarith⟩,
        ⟨by simp; linarith, by simp; linarith⟩, Subtype.ext ?_⟩
      simp [freeArc, gamX, hpt]

/-! ### Not a circle -/

/-- Two distinct points disconnect the circle. -/
theorem circle_not_isPreconnected_compl_pair (a b : Circle) (hab : a ≠ b) :
    ¬ IsPreconnected ({a, b}ᶜ : Set Circle) := by
  intro hpre
  set a1 := (a : ℂ).re
  set a2 := (a : ℂ).im
  set d1 := (b : ℂ).re - a1
  set d2 := (b : ℂ).im - a2
  have ha : a1 ^ 2 + a2 ^ 2 = 1 := by
    have := Circle.normSq_coe a
    rw [Complex.normSq_apply] at this; nlinarith
  have hb : (b : ℂ).re ^ 2 + (b : ℂ).im ^ 2 = 1 := by
    have := Circle.normSq_coe b
    rw [Complex.normSq_apply] at this; nlinarith
  have hd : 0 < d1 ^ 2 + d2 ^ 2 := by
    by_contra h
    have h1 : d1 = 0 := by nlinarith [sq_nonneg d1, sq_nonneg d2]
    have h2 : d2 = 0 := by nlinarith [sq_nonneg d1, sq_nonneg d2]
    exact hab (Circle.ext (Complex.ext (by simp only [d1] at h1; linarith)
      (by simp only [d2] at h2; linarith))).symm
  -- the side function
  let g : Circle → ℝ := fun z ↦ ((z : ℂ).im - a2) * d1 - ((z : ℂ).re - a1) * d2
  have hg : Continuous g := by fun_prop
  -- zeros of `g` on the circle are `a` and `b`
  have hzero : ∀ z : Circle, g z = 0 → z = a ∨ z = b := by
    intro z hz
    set z1 := (z : ℂ).re
    set z2 := (z : ℂ).im
    have hz1 : z1 ^ 2 + z2 ^ 2 = 1 := by
      have := Circle.normSq_coe z
      rw [Complex.normSq_apply] at this; nlinarith
    set n := d1 ^ 2 + d2 ^ 2
    set t := ((z1 - a1) * d1 + (z2 - a2) * d2) / n
    have hz : (z2 - a2) * d1 - (z1 - a1) * d2 = 0 := hz
    have e1 : z1 - a1 = t * d1 := by
      simp only [t]; field_simp; linear_combination (-d2) * hz
    have e2 : z2 - a2 = t * d2 := by
      simp only [t]; field_simp; linear_combination d1 * hz
    have hdot : a1 * d1 + a2 * d2 = -n / 2 := by
      simp only [n, d1, d2]; linear_combination (1 / 2 : ℝ) * hb - (1 / 2 : ℝ) * ha
    have ht : t * (t - 1) * n = 0 := by
      have : (a1 + t * d1) ^ 2 + (a2 + t * d2) ^ 2 = 1 := by
        rw [← e1, ← e2]; ring_nf; linarith
      linear_combination this - ha - 2 * t * hdot
    rcases mul_eq_zero.1 ht with h | h
    · rcases mul_eq_zero.1 h with h | h
      · left
        refine Circle.ext (Complex.ext ?_ ?_)
        · change z1 = a1; rw [h] at e1; linarith
        · change z2 = a2; rw [h] at e2; linarith
      · right
        have h1 : t = 1 := by linarith
        refine Circle.ext (Complex.ext ?_ ?_)
        · change z1 = (b : ℂ).re; rw [h1] at e1; simp only [d1] at e1; linarith
        · change z2 = (b : ℂ).im; rw [h1] at e2; simp only [d2] at e2; linarith
    · exact absurd h hd.ne'
  -- two points where `g` has opposite signs
  set m := Real.sqrt (d1 ^ 2 + d2 ^ 2)
  have hm : 0 < m := Real.sqrt_pos.2 hd
  have hm2 : m ^ 2 = d1 ^ 2 + d2 ^ 2 := Real.sq_sqrt hd.le
  set k := a1 * d2 - a2 * d1
  have hdot : a1 * d1 + a2 * d2 = -(d1 ^ 2 + d2 ^ 2) / 2 := by
    simp only [d1, d2]; linear_combination (1 / 2 : ℝ) * hb - (1 / 2 : ℝ) * ha
  have hk : k ^ 2 < m ^ 2 := by
    have e : k ^ 2 + (a1 * d1 + a2 * d2) ^ 2 = m ^ 2 := by
      rw [hm2]; simp only [k]; linear_combination (d1 ^ 2 + d2 ^ 2) * ha
    have : 0 < (a1 * d1 + a2 * d2) ^ 2 := by rw [hdot]; nlinarith [hd]
    linarith
  have hk' : |k| < m := abs_lt_of_sq_lt_sq hk hm.le
  have hw (s : ℝ) (hs : s ^ 2 = 1) : ‖(⟨-s * d2 / m, s * d1 / m⟩ : ℂ)‖ = 1 := by
    have h2 : ‖(⟨-s * d2 / m, s * d1 / m⟩ : ℂ)‖ ^ 2 = 1 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_mk]
      field_simp
      linear_combination (d1 ^ 2 + d2 ^ 2) * hs - hm2
    have := norm_nonneg (⟨-s * d2 / m, s * d1 / m⟩ : ℂ)
    nlinarith
  let w (s : ℝ) (hs : s ^ 2 = 1) : Circle :=
    ⟨⟨-s * d2 / m, s * d1 / m⟩, mem_sphere_zero_iff_norm.2 (hw s hs)⟩
  have hgw (s : ℝ) (hs : s ^ 2 = 1) : g (w s hs) = s * m + k := by
    change (s * d1 / m - a2) * d1 - (-s * d2 / m - a1) * d2 = s * m + k
    simp only [k]
    field_simp
    linear_combination (-s) * hm2
  have hga : g a = 0 := by simp [g, a1, a2]
  have hgb : g b = 0 := by simp only [g, d1, d2]; ring
  have hmem (z : Circle) (hz : g z ≠ 0) : z ∈ ({a, b}ᶜ : Set Circle) := by
    rintro (rfl | rfl)
    · exact hz hga
    · exact hz hgb
  have e1 : (1 : ℝ) ^ 2 = 1 := by norm_num
  have e2 : (-1 : ℝ) ^ 2 = 1 := by norm_num
  have hk2 := abs_lt.1 hk'
  have hp : g (w 1 e1) ≠ 0 := by rw [hgw 1 e1]; linarith
  have hn : g (w (-1) e2) ≠ 0 := by rw [hgw (-1) e2]; linarith
  obtain ⟨z, hz, hz0⟩ := hpre.intermediate_value (hmem _ hn) (hmem _ hp) hg.continuousOn
    (show (0 : ℝ) ∈ Icc _ _ by
      rw [hgw 1 e1, hgw (-1) e2]
      constructor <;> linarith)
  rcases hzero z hz0 with rfl | rfl
  · exact hz (Or.inl rfl)
  · exact hz (Or.inr rfl)

/-- The boundary point `(1, 0)` of the disc. -/
def pPlus : X := ⟨((1 : ℂ), (0 : ℝ)), one_mem_XS⟩

/-- The boundary point `(-1, 0)` of the disc. -/
def pMinus : X := ⟨((-1 : ℂ), (0 : ℝ)), neg_one_mem_XS⟩

theorem pPlus_ne_pMinus : pPlus ≠ pMinus := by
  intro h
  have := congrArg (fun p : X ↦ ((p : E).1).re) h
  simp [pPlus, pMinus] at this
  norm_num at this

/-- The disc minus `(±1, 0)` is star-shaped about the centre. -/
theorem starConvex_D_diff :
    StarConvex ℝ (0 : E) (D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))}) := by
  intro p hp a b ha hb hab
  obtain ⟨⟨hp1, hp2⟩, hpn⟩ := hp
  simp only [smul_zero, zero_add]
  refine ⟨⟨?_, by simp [hp2]⟩, ?_⟩
  · rw [Prod.smul_fst, norm_smul, Real.norm_eq_abs, abs_of_nonneg hb]
    nlinarith [norm_nonneg p.1]
  · rcases eq_or_lt_of_le (show b ≤ 1 by linarith) with h | h
    · rw [h, one_smul]; exact hpn
    · intro hm
      have hn : ‖(b • p).1‖ = 1 := by
        rcases hm with hm | hm <;> rw [hm] <;> simp
      rw [Prod.smul_fst, norm_smul, Real.norm_eq_abs, abs_of_nonneg hb] at hn
      nlinarith [norm_nonneg p.1]

theorem isPreconnected_compl_pair : IsPreconnected ({pPlus, pMinus}ᶜ : Set X) := by
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
  have h : Subtype.val '' ({pPlus, pMinus}ᶜ : Set X) =
      (D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))}) ∪ S := by
    ext q
    simp only [mem_image, mem_compl_iff, mem_insert_iff, mem_singleton_iff, mem_union,
      Set.mem_sdiff]
    constructor
    · rintro ⟨p, hp, rfl⟩
      rcases p.property with hD | hS
      · refine Or.inl ⟨hD, ?_⟩
        rintro (h | h)
        · exact hp (Or.inl (Subtype.ext h))
        · exact hp (Or.inr (Subtype.ext h))
      · exact Or.inr hS
    · rintro (⟨hD, hn⟩ | hS)
      · refine ⟨⟨q, Or.inl hD⟩, ?_, rfl⟩
        rintro (h | h)
        · exact hn (Or.inl (congrArg Subtype.val h))
        · exact hn (Or.inr (congrArg Subtype.val h))
      · refine ⟨⟨q, Or.inr hS⟩, ?_, rfl⟩
        obtain ⟨t, ht, rfl⟩ := hS
        have hpm : ∀ r : ℂ, ‖r‖ = 1 → gam t ≠ (r, (0 : ℝ)) := by
          intro r hr he
          have h0 : t = 0 := (gam_mem_D_iff ht).1 (by rw [he]; exact ⟨hr.le, rfl⟩)
          rw [h0, gam_zero] at he
          have := congrArg (fun p : E ↦ ‖p.1‖) he
          simp [hr] at this
        rintro (h | h)
        · exact hpm 1 (by simp) (congrArg Subtype.val h)
        · exact hpm (-1) (by simp) (congrArg Subtype.val h)
  rw [h]
  have h0 : (0 : E) ∈ D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))} := by
    refine ⟨zero_mem_D, ?_⟩
    rintro (h | h) <;> simp [Prod.ext_iff] at h
  exact IsPreconnected.union 0 h0 ⟨0, mem_Ici.2 le_rfl, gam_zero⟩
    (starConvex_D_diff.isPathConnected h0).isConnected.isPreconnected
    isConnected_S.isPreconnected

/-- `X` is not homeomorphic to the circle. -/
theorem not_nonempty_homeomorph_circle : ¬ Nonempty (X ≃ₜ Circle) := by
  rintro ⟨φ⟩
  have h := isPreconnected_compl_pair.image φ φ.continuous.continuousOn
  rw [Set.image_compl_eq φ.bijective, image_pair] at h
  exact circle_not_isPreconnected_compl_pair _ _ (φ.injective.ne pPlus_ne_pMinus) h

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_015

-- Source: TbeOp4445.lean
section _Consolidated_016

/-!
# Superstability and stability at a point of a zero-dimensional metric space

A nondegenerate connected parameter cannot move a point through a totally disconnected
target. At a nonisolated point of a zero-dimensional metric space, one can nevertheless
perturb the identity uniformly by collapsing a small clopen neighborhood to another
point in it. The Cantor space supplies a compact example. The separate comb construction
gives a counterexample to the catalogue's Houston Problem 44 even among planar continua.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Metric Topology Filter
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4445

/-- Every point of a totally disconnected space is superstable. -/
theorem not_pseudoUnstable {X : Type} [TopologicalSpace X] [TotallyDisconnectedSpace X]
    (p : X) : ¬ IsPseudoUnstablePoint p := by
  rintro ⟨C, t, a, F, hC, hF, ha, hmiss⟩
  have : Nontrivial C := hC.1.1
  have : ConnectedSpace C := hC.1.2.2.1
  obtain ⟨b, hba⟩ := exists_ne a
  have heq := TotallyDisconnectedSpace.eq_of_continuous (fun c : C => F (p, c))
    (hF.comp (continuous_const.prodMk continuous_id)) b a
  exact hmiss p b hba (heq.trans (ha p))

/-- In a zero-dimensional metric space, instability of the identity is equivalent to
nonisolation. -/
theorem unstable_iff_not_isOpen {X : Type} [MetricSpace X] [ZeroDimensionalSpace X] (p : X) :
    IsUnstableMapAt (id : X → X) p ↔ ¬ IsOpen ({p} : Set X) := by
  classical
  constructor
  · rintro ⟨_, h⟩ hsing
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hsing p (mem_singleton p)
    obtain ⟨g, _, hclose, hmiss⟩ := h r hr
    exact hmiss ⟨p, hball (mem_ball'.2 (hclose p))⟩
  · intro hp
    refine ⟨continuous_id, fun ε hε => ?_⟩
    obtain ⟨V, hV, hpV, hsub⟩ := exists_isClopen_mem_of_isOpen isOpen_ball
      (mem_ball_self (half_pos hε) : p ∈ ball p (ε / 2))
    obtain ⟨q, hqV, hqp⟩ : ∃ q ∈ V, q ≠ p := by
      by_contra! hall
      exact hp ((Subset.antisymm (fun x hx => hall x hx) (singleton_subset_iff.2 hpV)) ▸ hV.isOpen)
    refine ⟨V.piecewise (fun _ => q) id, Continuous.piecewise (by simp [hV.frontier_eq])
      continuous_const continuous_id, ?_, ?_⟩
    · intro x
      by_cases hx : x ∈ V
      · rw [piecewise_eq_of_mem _ _ _ hx]
        have hx' : dist x p < ε / 2 := hsub hx
        have hq' : dist q p < ε / 2 := hsub hqV
        exact (dist_triangle_right x q p).trans_lt (by linarith)
      · simpa [piecewise, hx] using hε
    · rintro ⟨x, hx⟩
      by_cases hv : x ∈ V
      · exact hqp (by simpa [piecewise, hv] using hx)
      · have he : x = p := by simpa [piecewise, hv] using hx
        exact hv (he ▸ hpV)

section Cantor

/-- A compatible metric on Cantor space. -/
noncomputable local instance cantorMetric : MetricSpace (ℕ → Bool) :=
  TopologicalSpace.metrizableSpaceMetric _

/-- On the compact Cantor space every point is superstable and unstable. -/
theorem cantor_counterexample : CompactSpace (ℕ → Bool) ∧
    ∀ p : ℕ → Bool, ¬ IsPseudoUnstablePoint p ∧ IsUnstableMapAt id p := by
  refine ⟨inferInstance, fun p => ⟨not_pseudoUnstable p, (unstable_iff_not_isOpen p).2 ?_⟩⟩
  intro hp
  let s (n : ℕ) := Function.update p n (!(p n))
  have hs : Tendsto s atTop (𝓝 p) := by
    refine tendsto_pi_nhds.2 fun k => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, Function.update_of_ne hn.ne]
  obtain ⟨n, hn⟩ := (hs.eventually (hp.mem_nhds (mem_singleton p))).exists
  have he : s n = p := hn
  simpa [s] using congrFun he n

end Cantor

/-- The limiting tooth of the comb disproves the assertion even among planar metric continua. -/
theorem disproved : ¬ KuperbergSuperstableImpliesStableMetric :=
  fun h => h CombSpace Comb.midpoint Comb.superstable Comb.unstable

end TopologyByExample.OpenProblems.Solutions.TbeOp4445

end
end _Consolidated_016

-- Source: TbeOp3608.lean
section _Consolidated_017

/-!
# TBE-OP-3608: a fourfold covering of continua with no `4`-crisp restriction

We disprove `HoustonAndNadlerContinua.HeathKFoldCoveringMapHasKCrispRestriction`. Heath (*Exactly
`k`-to-1 maps*, Question 12) recalls that every crisp map is a two-fold covering and every two-fold
covering map has a crisp restriction to a subcontinuum, and asks what the relationship is between
`k`-crisp maps and `k`-fold covering maps. The formal statement is the `k`-analogue of the second
fact for `k ≥ 3`; we refute it for `k = 4`.

The map `(a, b) ↦ (a², b²)` of the torus is a fourfold covering; restrict it over the figure eight
`Y = {a = 1} ∪ {b = 1}`. Its total space is a grid of four circles. If a subcontinuum `K` of `Y`
has connected preimage, the coordinate projections of that preimage are connected and invariant
under the antipodal map, hence onto, so `K = Y`. Over the horizontal circle of `Y` the preimage
consists of two circles each mapped two-to-one, so the restriction over `Y` is not `4`-crisp.

The answer is elementary for the question in this form. No published source recording this
answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

private theorem crisp_inj_on_lift {X Y M : Type*} [TopologicalSpace X] [T2Space X]
    [TopologicalSpace Y] [TopologicalSpace M] [PreconnectedSpace M] {k : ℕ} {f : X → Y}
    (hc : IsKCrispMap k f) {B : Set Y} (hB : IsCompact B) (hconn : IsConnected B)
    (hproper : B ≠ univ) (s : M → X) (hs : Continuous s) (hsub : ∀ x, f (s x) ∈ B)
    (u v : M) (heq : f (s u) = f (s v)) : s u = s v := by
  obtain ⟨K, hd, hcov, hK⟩ := hc.2.2 B hB hconn hconn.1 hproper
  have hfull (x : M) : ∃ i, s x ∈ K i := mem_iUnion.mp (hcov ▸ hsub x)
  obtain ⟨i, hi⟩ := hfull u
  let J := {j : Fin k // j ≠ i}
  let L := ⋃ j : J, s ⁻¹' K j.val
  have hL : IsClosed L := isClosed_iUnion_of_finite fun j ↦ (hK j.val).1.isClosed.preimage hs
  have hdis : Disjoint (s ⁻¹' K i) L := by
    apply disjoint_left.mpr
    rintro x hx hxL
    obtain ⟨j, hj⟩ := mem_iUnion.mp hxL
    exact (hd j.property.symm).notMem_of_mem_left hx hj
  have hcover : (univ : Set M) ⊆ s ⁻¹' K i ∪ L := by
    intro x _
    obtain ⟨j, hj⟩ := hfull x
    by_cases he : j = i
    · exact Or.inl (he ▸ hj)
    · exact Or.inr (mem_iUnion.mpr ⟨⟨j, he⟩, hj⟩)
  have hside := (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
    (isPreconnected_univ (α := M)) _ _ ((hK i).1.isClosed.preimage hs) hL hcover hdis
  have hv : s v ∈ K i := (hside.resolve_right
    (fun h ↦ hdis.notMem_of_mem_left hi (h (mem_univ u)))) (mem_univ v)
  obtain ⟨e, he⟩ := (hK i).2.2
  exact congrArg Subtype.val (e.injective (Subtype.ext ((he ⟨s u, hi⟩).trans
    (heq.trans (he ⟨s v, hv⟩).symm))))

/-- The connected fourfold torus grid gives a counterexample to Heath's proposed
four-crisp restriction of a covering between metric continua. -/
theorem disproved : ¬ HeathKFoldCoveringMapHasKCrispRestriction := by
  intro h
  obtain ⟨K, hK, _, _, hpre, hcrisp⟩ :=
    h 4 (by decide) ↥grid ↥cross cover metric_grid metric_cross cover_four
  obtain rfl := base_eq_univ hK.isClosed hpre
  let f := (univ : Set ↥cross).restrictPreimage cover
  let s (t : Circle) : ↥(cover ⁻¹' (univ : Set ↥cross)) :=
    ⟨⟨(t, 1), Or.inr (one_pow 2)⟩, mem_univ _⟩
  let row (t : Circle) : ↥(univ : Set ↥cross) := ⟨⟨(t, 1), Or.inr rfl⟩, mem_univ _⟩
  have hs : Continuous s :=
    ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _
  have hrow : Continuous row :=
    ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _
  have hproper : range row ≠ univ := by
    intro he
    let b : ↥(univ : Set ↥cross) := ⟨⟨(1, -1), Or.inl rfl⟩, mem_univ _⟩
    obtain ⟨t, ht⟩ := he.ge (mem_univ b)
    exact (Circle.neg_ne_self 1).symm (congrArg (fun z : ↥(univ : Set ↥cross) ↦ z.val.val.2) ht)
  have hsub (t : Circle) : f (s t) ∈ range row := by
    refine ⟨t ^ 2, Subtype.ext (Subtype.ext (Prod.ext rfl ?_))⟩
    exact (one_pow 2).symm
  have he : f (s (-1)) = f (s 1) := by
    apply Subtype.ext
    apply Subtype.ext
    exact Prod.ext (by change (-1 : Circle) ^ 2 = 1 ^ 2; simp [pow_two]) rfl
  have ht := crisp_inj_on_lift (f := f) hcrisp (isCompact_range hrow) (isConnected_range hrow)
    hproper s hs hsub (-1) 1 he
  exact Circle.neg_ne_self 1 (congrArg (fun z : ↥(cover ⁻¹' (univ : Set ↥cross)) ↦ z.val.val.1) ht)

end TopologyByExample.OpenProblems.Solutions.TbeOp3608

end
end _Consolidated_017

-- Source: TbeOp4204/Speed.lean
section _Consolidated_018

/-!
# A disc with a spiral: the speed function, rotations and advancing along the spiral

Fix a nonempty closed set `F ⊆ X`. The *speed* `s p = dist(p, F) / 4` is continuous, takes values in
`[0, 1/2]`, is `1/4`-Lipschitz and vanishes exactly on `F`. Following the cited paper, points of the
disc are rotated by the angle `s p` and points of the spiral are advanced by `s p` along it.

* Rotations: `z ↦ z e^{i s(z)}` is injective on the disc (if `z₁ e^{i s₁} = z₂ e^{i s₂}` then with
  `δ = s₂ - s₁` we get `|δ| ≤ ‖z₁ - z₂‖ / 4 = ‖z₂‖ ‖e^{iδ} - 1‖ / 4 ≤ |δ| / 4`) and maps each circle
  `‖z‖ = r` onto itself (intermediate value theorem for `θ ↦ θ + s(r e^{iθ})` on `[φ - 1/2, φ]`).
* Advancing: `G t = t + s(γ t)` satisfies `G u - G t ≥ (u - t) / 2` for `0 ≤ t ≤ u`, because `γ` is
  `2`-Lipschitz; so `G` is strictly increasing, `G t ≥ t`, and `G` maps `[0, ∞)` onto `[G 0, ∞)`.

The paper uses the speed `dist(p, F)` in a different metric; the factor `1/4` here makes the
injectivity arguments immediate.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-! ### Points of the disc and of the spiral -/

/-- The point `(r e^{iθ}, 0)` of the disc, for `0 ≤ r ≤ 1`. -/
def circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (θ : ℝ) : X :=
  ⟨((r : ℂ) * cis θ, 0), Or.inl ⟨by
    rw [norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr.1]
    exact hr.2, rfl⟩⟩

theorem continuous_circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : Continuous (circX hr) := by
  refine Continuous.subtype_mk ?_ _
  exact (continuous_const.mul continuous_cis).prodMk continuous_const

theorem norm_circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (θ : ℝ) : ‖((circX hr θ : X) : E).1‖ = r := by
  change ‖(r : ℂ) * cis θ‖ = r
  rw [norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr.1]

/-- The spiral as a map `ℝ → X` (constant on `(-∞, 0]`). -/
def gX (t : ℝ) : X := ⟨gam (max t 0), gam_mem_XS (le_max_right _ _)⟩

theorem continuous_gX : Continuous gX := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_gam.comp (continuous_id.max continuous_const)

theorem gX_val {t : ℝ} (ht : 0 ≤ t) : (gX t : E) = gam t := by
  simp [gX, max_eq_left ht]

theorem gX_zero : gX 0 = c0 := Subtype.ext (by simp [gX, c0, gam_zero])

/-- Every point of `X` is in the disc or is a point `γ t`, `t > 0`, of the spiral. -/
theorem cases_point (p : X) : (p : E).2 = 0 ∨ ∃ t > 0, p = gX t := by
  rcases p.property with hp | ⟨t, ht, hpt⟩
  · exact Or.inl hp.2
  · rcases eq_or_lt_of_le (mem_Ici.1 ht) with h | h
    · subst h; left; rw [← hpt, gam_zero]; rfl
    · exact Or.inr ⟨t, h, Subtype.ext (by rw [gX_val h.le, hpt])⟩

theorem gX_snd_pos {t : ℝ} (ht : 0 < t) : 0 < (gX t : E).2 := by
  rw [gX_val ht.le]; exact sig_pos ht

theorem gX_injOn : InjOn gX (Ici 0) := by
  intro a ha b hb h
  have h' : (gX a : E) = gX b := congrArg Subtype.val h
  rw [gX_val ha, gX_val hb] at h'
  exact gam_injOn ha hb h'

/-- A point of the disc in the spiral is the centre. -/
theorem eq_c0_of_snd {p : X} (hp : (p : E).2 = 0) {t : ℝ} (ht : 0 ≤ t) (h : p = gX t) :
    t = 0 := by
  rcases eq_or_lt_of_le ht with h0 | h0
  · exact h0.symm
  · have := gX_snd_pos h0; rw [← h, hp] at this; exact absurd this (lt_irrefl 0)

/-- Distance between two points of the disc. -/
theorem dist_of_snd {p q : X} (hp : (p : E).2 = 0) (hq : (q : E).2 = 0) :
    dist p q = ‖(p : E).1 - (q : E).1‖ := by
  rw [Subtype.dist_eq, Prod.dist_eq, hp, hq, dist_self, dist_eq_norm]
  exact max_eq_left (norm_nonneg _)

theorem norm_le_one (p : X) : ‖(p : E).1‖ ≤ 1 := (norm_le_one_of_mem p.property).1

theorem dist_le_two (p q : X) : dist p q ≤ 2 := by
  rw [Subtype.dist_eq, Prod.dist_eq]
  have hp := norm_le_one_of_mem p.property
  have hq := norm_le_one_of_mem q.property
  refine max_le ?_ ?_
  · rw [dist_eq_norm]
    linarith [norm_sub_le (p : E).1 (q : E).1]
  · rw [Real.dist_eq]
    have := abs_sub (p : E).2 (q : E).2
    linarith

/-- The circle `‖z‖ = r` of the disc. -/
def circleSet (r : ℝ) : Set X := {p | (p : E).2 = 0 ∧ ‖(p : E).1‖ = r}

theorem circleSet_eq_range {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : circleSet r = range (circX hr) := by
  ext p
  constructor
  · rintro ⟨h2, h1⟩
    refine ⟨Complex.arg (p : E).1, Subtype.ext (Prod.ext ?_ ?_)⟩
    · change (r : ℂ) * cis _ = (p : E).1
      rw [← h1, cis]; exact Complex.norm_mul_exp_arg_mul_I _
    · exact h2.symm
  · rintro ⟨θ, rfl⟩
    exact ⟨rfl, norm_circX hr θ⟩

theorem isConnected_circleSet {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : IsConnected (circleSet r) := by
  rw [circleSet_eq_range hr]
  exact isConnected_range (continuous_circX hr)

/-! ### The speed function -/

section speed

variable (F : Set X)

/-- The speed `s p = dist(p, F) / 4`. -/
def spd (p : X) : ℝ := infDist p F / 4

theorem continuous_spd : Continuous (spd F) := (continuous_infDist_pt F).div_const 4

theorem spd_nonneg (p : X) : 0 ≤ spd F p := div_nonneg infDist_nonneg (by norm_num)

variable {F}

theorem spd_le_half (hne : F.Nonempty) (p : X) : spd F p ≤ 1 / 2 := by
  obtain ⟨q, hq⟩ := hne
  have := (infDist_le_dist_of_mem hq (x := p)).trans (dist_le_two p q)
  unfold spd; linarith

theorem abs_spd_sub_le (p q : X) : |spd F p - spd F q| ≤ dist p q / 4 := by
  unfold spd
  rw [← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
  gcongr
  rw [abs_sub_le_iff]
  constructor
  · linarith [infDist_le_infDist_add_dist (s := F) (x := p) (y := q)]
  · linarith [infDist_le_infDist_add_dist (s := F) (x := q) (y := p), dist_comm p q]

theorem spd_eq_zero_iff (hF : IsClosed F) (hne : F.Nonempty) (p : X) : spd F p = 0 ↔ p ∈ F := by
  rw [hF.mem_iff_infDist_zero hne]; unfold spd; constructor <;> intro h <;> linarith

theorem spd_pos (hF : IsClosed F) (hne : F.Nonempty) {p : X} (hp : p ∉ F) : 0 < spd F p :=
  lt_of_le_of_ne (spd_nonneg F p) (fun h ↦ hp ((spd_eq_zero_iff hF hne p).1 h.symm))

/-! ### Rotations -/

/-- Rotation by the speed is injective on the disc, even after a common nonzero scaling. -/
theorem rot_inj {p q : X} (hp : (p : E).2 = 0) (hq : (q : E).2 = 0)
    (h : (p : E).1 * cis (spd F p) = (q : E).1 * cis (spd F q)) : p = q := by
  set z₁ := (p : E).1
  set z₂ := (q : E).1
  set δ := spd F q - spd F p
  have hz : z₁ = z₂ * cis δ := by
    have e : z₁ = z₁ * cis (spd F p) * cis (-spd F p) := by
      rw [mul_assoc, ← cis_add, add_neg_cancel, cis_zero, mul_one]
    rw [e, h, mul_assoc, ← cis_add, ← sub_eq_add_neg]
  have h1 : ‖z₁ - z₂‖ ≤ |δ| := by
    rw [hz, show z₂ * cis δ - z₂ = z₂ * (cis δ - cis 0) by rw [cis_zero]; ring, norm_mul]
    calc ‖z₂‖ * ‖cis δ - cis 0‖ ≤ 1 * |δ - 0| := by
          gcongr
          · exact norm_le_one q
          · exact norm_cis_sub_cis_le δ 0
      _ = |δ| := by simp
  have h2 : |δ| ≤ ‖z₁ - z₂‖ / 4 := by
    rw [← dist_of_snd hp hq, show δ = -(spd F p - spd F q) by ring, abs_neg]
    exact abs_spd_sub_le p q
  have h3 : ‖z₁ - z₂‖ = 0 := by
    have := norm_nonneg (z₁ - z₂); have := abs_nonneg δ; linarith
  refine Subtype.ext (Prod.ext (sub_eq_zero.1 (norm_eq_zero.1 h3)) ?_)
  rw [hp, hq]

/-- Rotation by the speed maps each circle of the disc onto itself. -/
theorem rot_surj (hne : F.Nonempty) {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (w : ℂ) (hw : ‖w‖ = r) :
    ∃ p : X, (p : E).2 = 0 ∧ ‖(p : E).1‖ = r ∧ (p : E).1 * cis (spd F p) = w := by
  set φ := Complex.arg w
  let L : ℝ → ℝ := fun θ ↦ θ + spd F (circX hr θ)
  have hL : Continuous L := continuous_id.add ((continuous_spd F).comp (continuous_circX hr))
  have h0 : L (φ - 1 / 2) ≤ φ := by
    have := spd_le_half hne (circX hr (φ - 1 / 2)); simp only [L]; linarith
  have h1 : φ ≤ L φ := by
    have := spd_nonneg F (circX hr φ); simp only [L]; linarith
  obtain ⟨θ, -, hθ⟩ := intermediate_value_Icc (by linarith : φ - 1 / 2 ≤ φ) hL.continuousOn
    ⟨h0, h1⟩
  refine ⟨circX hr θ, rfl, norm_circX hr θ, ?_⟩
  change (r : ℂ) * cis θ * cis (spd F (circX hr θ)) = w
  rw [mul_assoc, ← cis_add]
  change (r : ℂ) * cis (L θ) = w
  rw [hθ, ← hw, cis]
  exact Complex.norm_mul_exp_arg_mul_I w

/-! ### Advancing along the spiral -/

variable (F) in
/-- The advanced parameter `G t = t + s(γ t)`. -/
def G (t : ℝ) : ℝ := t + spd F (gX t)

theorem continuous_G : Continuous (G F) := continuous_id.add ((continuous_spd F).comp continuous_gX)

theorem le_G (t : ℝ) : t ≤ G F t := by have := spd_nonneg F (gX t); unfold G; linarith

theorem G_sub_ge {t u : ℝ} (ht : 0 ≤ t) (htu : t ≤ u) : (u - t) / 2 ≤ G F u - G F t := by
  have hu : 0 ≤ u := ht.trans htu
  have h1 := abs_spd_sub_le (F := F) (gX u) (gX t)
  have h2 : dist (gX u) (gX t) ≤ 2 * |u - t| := by
    rw [Subtype.dist_eq, gX_val hu, gX_val ht]; exact dist_gam_le hu ht
  rw [abs_of_nonneg (by linarith : 0 ≤ u - t)] at h2
  have h3 := (abs_le.1 h1).1
  unfold G; linarith

theorem G_strictMonoOn : StrictMonoOn (G F) (Ici 0) := by
  intro t ht u _ htu
  have := G_sub_ge (F := F) ht htu.le
  linarith

theorem G_lt_G {t u : ℝ} (ht : 0 ≤ t) (htu : t < u) : G F t < G F u :=
  G_strictMonoOn ht (mem_Ici.2 (ht.trans htu.le)) htu

theorem G_injOn : InjOn (G F) (Ici 0) := G_strictMonoOn.injOn

theorem G_zero : G F 0 = spd F c0 := by simp [G, gX_zero]

/-- `G` maps `[0, ∞)` onto `[G 0, ∞)`. -/
theorem exists_G_eq {τ : ℝ} (hτ : G F 0 ≤ τ) : ∃ t, 0 ≤ t ∧ t ≤ τ ∧ G F t = τ := by
  have hτ0 : 0 ≤ τ := le_trans (by rw [G_zero]; exact spd_nonneg F c0) hτ
  obtain ⟨t, ht, hGt⟩ := intermediate_value_Icc hτ0 (continuous_G (F := F)).continuousOn
    ⟨hτ, le_G τ⟩
  exact ⟨t, ht.1, ht.2, hGt⟩

end speed

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_018

-- Source: TbeOp4200.lean
section _Consolidated_019

/-!
# TBE-OP-4200: Iliadis's problem for Moore spaces

For every Hausdorff space `R` there is a nontrivial Moore space on which every continuous map into
`R` is constant (`exists_moore_constant`). In particular this holds for every Moore space `R`,
which answers the Moore-space case of Iliadis's Problem 183 of the Houston Problem Book
(`proved`).

## Source and provenance

The theorem is due to H. Brandenburg and A. Mysior, *For every Hausdorff space Y there exists a
non-trivial Moore space on which all continuous functions into Y are constant*, Pacific J. Math.
111 (1984) 1–8 (open access; read in full). The paper also makes the space metacompact, which is
not needed here and not proved. Its §2 (Lemma 1, the Bernstein-type partition, and Lemma 2, the
space `S` with two end points identified by every continuous map into `Y`) is followed in
`Cardinals.lean`, `Concrete.lean` and `KeyLemma.lean`, with the changes recorded there. Its §3,
which turns `S` into the final space through the iteration `M_{k+1} = S(M_k)` and a topology on
the union, is replaced by the agents' own construction on finite lists (`ListSpace.lean`): the
copy of `S` attached at a list `w` has its lower end at the empty list and its upper end at `w`,
so every list is identified with the empty list. Nothing here is claimed as new.

The question goes back to S. Iliadis and V. Tzannes, *Spaces on which every continuous map into a
given space is constant*, Canad. J. Math. 38 (1986) 1281–1298 (read), who call a space
`R`-monolithic when every continuous map from it into `R` is constant and ask, for a space `R`
with a property `P`, whether there is an `R`-monolithic space with property `P`, naming the
Moore spaces among the cases of interest. Brandenburg and Mysior state their theorem as an answer
to a question of H. Herrlich on embeddings into powers and do not mention Iliadis's question.
The text of the Houston Problem Book itself was not consulted; the statement follows the
catalogue.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.OpenProblems

namespace TopologyByExample.BrandenburgMysior

/-- The tower is nonempty. -/
instance (R : Type) : Nonempty (K R) := ⟨(⟨0, Sum.inr 0⟩ : Σ n, Tower R n)⟩

/-- Brandenburg–Mysior: for every Hausdorff space `R` there is a nontrivial Moore space on which
every continuous map into `R` is constant. -/
theorem exists_moore_constant (R : Type) [TopologicalSpace R] [T2Space R] :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ IsMooreSpace X ∧ ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y := by
  obtain ⟨Z, hZ⟩ := exists_partition (aleph0_le_mk_seq R)
    (fam R : (R → ℕ → Set (List (K R))) → Set (ℕ → K R)) (mk_index_le R)
  refine ⟨(nd Z).Sp, inferInstance, NbhdData.nontrivial, NbhdData.isMooreSpace,
    fun f hf x y => ?_⟩
  have hw : ∀ w : (nd Z).Sp, f [] = f w := fun w =>
    key (aleph0_le_mk_seq R) (mk_lt_cof R) hZ (fun s => f (s :: w)) (f []) (f w)
      (fun _ hV => NbhdData.tendsto_nil hf w hV)
      (fun s _ hV => NbhdData.tendsto_cons hf s w hV)
      (fun _ hV => NbhdData.tendsto_self hf w hV)
  rw [← hw x, ← hw y]

end TopologyByExample.BrandenburgMysior

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4200

/-- Iliadis's problem for Moore spaces has a positive answer: for every Moore space `R` there is a
nondegenerate Moore space on which every continuous map into `R` is constant. -/
theorem proved : HoustonAndNadlerContinua.IliadisMooreRMonolithicSpace := by
  intro R _ hR
  have : RegularSpace R := hR.1
  have : T1Space R := hR.2.1
  exact BrandenburgMysior.exists_moore_constant R

end TopologyByExample.OpenProblems.Solutions.TbeOp4200

end
end _Consolidated_019

-- Source: TbeOp4204/Construction.lean
section _Consolidated_020

/-!
# A disc with a spiral: self-maps built from a disc formula

Fix a nonempty closed set `F ⊆ X` with speed `s`. Given a continuous *disc formula* `Δ : X → E`
which sends the centre to `γ (s 0)`, agrees with the rotation `z ↦ z e^{i s}` on the boundary
circle and sends disc points into `X`, we define `f : X → X` by `f p = Δ p` on the disc and
`f (γ t) = γ (t + s(γ t))` on the spiral. The spiral branch is written as `γ (T ‖z‖ + s p)`, where
`T = ρ⁻¹`.

Continuity of `f` is checked separately within the closed disc (where `f = Δ`) and within the
open spiral `x ≠ 0`. Spiral points satisfy `x = ‖z‖ (1 - ‖z‖)`, so the only disc points in the
closure of the spiral are the centre and the boundary circle. Near the centre the spiral branch
`γ (T ‖z‖ + s p)` is continuous and takes the value `γ (s 0) = Δ 0`. Near the boundary circle the
spiral branch equals `((1 - u) z/‖z‖ e^{is}, u (1 - u))` with `u = (1 - ‖z‖) e^{-s}`, which is
continuous where `z ≠ 0` and equals the rotation on the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

section construction

variable (F : Set X)

/-- The spiral branch `γ (T ‖z‖ + s p)`. -/
def psi1 (p : X) : E := gam (T ‖(p : E).1‖ + spd F p)

/-- The spiral branch rewritten near the boundary circle: `((1 - u) z/‖z‖ e^{is}, u (1 - u))`
with `u = (1 - ‖z‖) e^{-s}`. -/
def psi2 (p : X) : E :=
  (((1 - (1 - ‖(p : E).1‖) * Real.exp (-spd F p) : ℝ) : ℂ) *
      ((p : E).1 / (‖(p : E).1‖ : ℂ)) * cis (spd F p),
    (1 - ‖(p : E).1‖) * Real.exp (-spd F p) * (1 - (1 - ‖(p : E).1‖) * Real.exp (-spd F p)))

/-- The map defined by a disc formula `Δ` on the disc and by advancing on the spiral. -/
def fE (Δ : X → E) (p : X) : E := if (p : E).2 = 0 then Δ p else psi1 F p

/-- The conditions on a disc formula. -/
structure DiscData (Δ : X → E) : Prop where
  cont : Continuous Δ
  centre : Δ c0 = gam (spd F c0)
  boundary : ∀ p : X, (p : E).2 = 0 → ‖(p : E).1‖ = 1 → Δ p = ((p : E).1 * cis (spd F p), 0)
  mem : ∀ p : X, (p : E).2 = 0 → Δ p ∈ XS

variable {F}

theorem T_zero : T 0 = 0 := by simp [T]

theorem psi1_gX {t : ℝ} (ht : 0 ≤ t) : psi1 F (gX t) = gam (G F t) := by
  simp only [psi1, G, gX_val ht, norm_gam_fst ht, T_rho]

theorem psi1_c0 : psi1 F c0 = gam (spd F c0) := by
  simp [psi1, c0, T_zero]

theorem fE_disc {Δ : X → E} {p : X} (hp : (p : E).2 = 0) : fE F Δ p = Δ p := ite_eq_left hp

theorem fE_gX {Δ : X → E} (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 ≤ t) :
    fE F Δ (gX t) = gam (G F t) := by
  rcases eq_or_lt_of_le ht with h | h
  · subst h
    rw [gX_zero, fE_disc (by simp [c0]), hΔ.centre, G_zero]
  · rw [fE, ite_eq_right (gX_snd_pos h).ne', psi1_gX ht]

theorem G_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ G F t := ht.trans (le_G t)

theorem fE_mem {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : fE F Δ p ∈ XS := by
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · rw [fE_disc hp]; exact hΔ.mem p hp
  · rw [fE_gX hΔ ht.le]; exact gam_mem_XS (G_nonneg ht.le)

/-- The self-map of `X` defined by a disc formula. -/
def fX {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : X := ⟨fE F Δ p, fE_mem hΔ p⟩

theorem fX_val {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : (fX hΔ p : E) = fE F Δ p := rfl

/-! ### Continuity -/

theorem sig_eq_rho (t : ℝ) : sig t = rho t * (1 - rho t) := by
  simp only [sig, rho]; ring

/-- Spiral points satisfy `x = ‖z‖ (1 - ‖z‖)`, hence so does every point of its closure. -/
theorem closure_spiral_subset :
    closure {q : X | (q : E).2 = 0}ᶜ ⊆ {q : X | (q : E).2 = ‖(q : E).1‖ * (1 - ‖(q : E).1‖)} := by
  refine closure_minimal ?_ (isClosed_eq (continuous_snd.comp continuous_subtypeVal) (by fun_prop))
  intro q hq
  rcases cases_point q with h | ⟨t, ht, rfl⟩
  · exact absurd h hq
  · change (gX t : E).2 = ‖(gX t : E).1‖ * (1 - ‖(gX t : E).1‖)
    rw [gX_val ht.le, norm_gam_fst ht.le, gam_snd, sig_eq_rho]

theorem continuousAt_psi1 {p : X} (hp : ‖(p : E).1‖ < 1) : ContinuousAt (psi1 F) p := by
  unfold psi1 T
  have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
  have hlog : ContinuousAt (fun q : X ↦ Real.log (1 - ‖(q : E).1‖)) p := by
    refine (Real.continuousAt_log (by linarith)).comp ?_
    exact (continuous_const.sub hn).continuousAt
  exact continuous_gam.continuousAt.comp (hlog.neg.add (continuous_spd F).continuousAt)

theorem continuousAt_psi2 {p : X} (hp : (p : E).1 ≠ 0) : ContinuousAt (psi2 F) p := by
  unfold psi2
  have hz : Continuous fun q : X ↦ (q : E).1 := by fun_prop
  have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
  have hs := continuous_spd F
  have hu : Continuous fun q : X ↦ (1 - ‖(q : E).1‖) * Real.exp (-spd F q) := by fun_prop
  have hdiv : ContinuousAt (fun q : X ↦ (q : E).1 / (‖(q : E).1‖ : ℂ)) p := by
    refine hz.continuousAt.div (Complex.continuous_ofReal.comp hn).continuousAt ?_
    simpa using hp
  refine ContinuousAt.prodMk ?_ ?_
  · refine ContinuousAt.mul (ContinuousAt.mul ?_ hdiv) (continuous_cis.comp hs).continuousAt
    exact (Complex.continuous_ofReal.comp (continuous_const.sub hu)).continuousAt
  · exact (hu.mul (continuous_const.sub hu)).continuousAt

theorem psi2_gX {t : ℝ} (ht : 0 < t) : psi2 F (gX t) = psi1 F (gX t) := by
  rw [psi1_gX ht.le]
  set s := spd F (gX t)
  have hr : 0 < rho t := rho_pos ht
  have hn : ‖(gX t : E).1‖ = rho t := by rw [gX_val ht.le, norm_gam_fst ht.le]
  have hu : (1 - rho t) * Real.exp (-s) = Real.exp (-(t + s)) := by
    rw [one_sub_rho, ← Real.exp_add]; ring_nf
  have hG : G F t = t + s := rfl
  unfold psi2
  rw [hn, hu, hG]
  refine Prod.ext ?_ ?_
  · change ((1 - Real.exp (-(t + s)) : ℝ) : ℂ) * ((gX t : E).1 / (rho t : ℂ)) * cis s =
      (rho (t + s) : ℂ) * cis (t + s)
    rw [gX_val ht.le, gam_fst, cis_add]
    have : (rho t : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    rw [mul_div_cancel_left₀ (cis t) this]
    simp only [rho]; ring
  · change Real.exp (-(t + s)) * (1 - Real.exp (-(t + s))) = sig (t + s)
    rfl

theorem psi2_boundary {p : X} (h1 : ‖(p : E).1‖ = 1) :
    psi2 F p = ((p : E).1 * cis (spd F p), 0) := by
  unfold psi2
  rw [h1]
  simp

theorem continuous_fE {Δ : X → E} (hΔ : DiscData F Δ) : Continuous (fE F Δ) := by
  rw [continuous_iff_continuousAt]
  intro p
  set Dx : Set X := {q : X | (q : E).2 = 0} with hDx_def
  have hDx : IsClosed Dx := isClosed_eq (continuous_snd.comp continuous_subtypeVal)
    continuous_const
  rw [← continuousWithinAt_univ, ← union_compl_self Dx, continuousWithinAt_union]
  constructor
  · by_cases hp : p ∈ Dx
    · exact hΔ.cont.continuousWithinAt.congr (fun q hq ↦ ite_eq_left hq) (ite_eq_left hp)
    · exact continuousWithinAt_of_notMem_closure (by rwa [hDx.closure_eq])
  · by_cases hcl : p ∈ closure Dxᶜ
    swap
    · exact continuousWithinAt_of_notMem_closure hcl
    have hrel : (p : E).2 = ‖(p : E).1‖ * (1 - ‖(p : E).1‖) := closure_spiral_subset hcl
    by_cases h1 : ‖(p : E).1‖ < 1
    · refine (continuousAt_psi1 h1).continuousWithinAt.congr (fun q hq ↦ ite_eq_right hq) ?_
      by_cases hp2 : (p : E).2 = 0
      · have hz : ‖(p : E).1‖ = 0 := by
          rw [hp2] at hrel
          rcases mul_eq_zero.1 hrel.symm with h | h
          · exact h
          · exact absurd h (by linarith)
        have hp0 : p = c0 := Subtype.ext (Prod.ext (norm_eq_zero.1 hz) hp2)
        subst hp0
        rw [fE_disc hp2, hΔ.centre, psi1_c0]
      · exact ite_eq_right hp2
    · have hn : ‖(p : E).1‖ = 1 := le_antisymm (norm_le_one p) (not_lt.1 h1)
      have hp2 : (p : E).2 = 0 := by rw [hrel, hn]; ring
      have hz : (p : E).1 ≠ 0 := by
        intro h; rw [h, norm_zero] at hn; exact zero_ne_one hn
      refine (continuousAt_psi2 (F := F) hz).continuousWithinAt.congr (fun q hq ↦ ?_) ?_
      · rcases cases_point q with h | ⟨t, ht, rfl⟩
        · exact absurd h hq
        · rw [fE, ite_eq_right (gX_snd_pos ht).ne', psi2_gX ht]
      · rw [fE_disc hp2, hΔ.boundary p hp2 hn, psi2_boundary hn]

theorem continuous_fX {Δ : X → E} (hΔ : DiscData F Δ) : Continuous (fX hΔ) :=
  Continuous.subtype_mk (continuous_fE hΔ) (fE_mem hΔ)

end construction

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_020

-- Source: SobolewskiContinuum/Chain3.lean
section _Consolidated_021

/-!
# Sobolewski's chainable booklet `Z` is a chainable continuum

The booklet `Z` of M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum
without the fixed point property*, Fund. Math. 228 (2015), 81–86; read in full),
realised concretely in `ℝ⁴` as `ZSpace`, is a chainable metric continuum. Compactness and
nontriviality are in `ZDefs`, the `ε`-maps in `Chain2`; connectedness follows from the
`ε`-maps by `connectedSpace_of_epsMaps`. The paper states chainability of `Z` without proof
(remarking that `Z` is an inverse limit of chainable finite booklets); the proof here, by
explicit `ε`-maps, is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-- The booklet is connected. -/
theorem connectedSpace_ZSpace : ConnectedSpace ZSpace :=
  connectedSpace_of_epsMaps exists_epsMap_ZSpace

/-- Sobolewski's booklet `Z` is a chainable continuum. -/
theorem isChainableContinuum_ZSpace : IsChainableContinuum ZSpace :=
  ⟨⟨⟨inferInstance, inferInstance, connectedSpace_ZSpace, inferInstance⟩, inferInstance⟩,
    exists_epsMap_ZSpace⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_021

-- Source: TbeOp4000.lean
section _Consolidated_022

/-!
# TBE-OP-4000: a nonseparating planar set whose continuous bijections are homeomorphisms

We prove `HoustonAndNadlerContinua.LelekNonseparatingPlanarContinuousBijectionHomeo`, answering
the question attributed to Lelek (Houston Problem Book, Problem 40, part 1): there is a set
`X ⊆ ℝ²` with connected complement, neither compact nor open, such that every continuous bijection
from `X` onto a subset of `ℝ²` is a homeomorphism.

`X` is a Bernstein-type set built by transfinite recursion (`exists_rigid_candidate`): it meets
both coordinates of a pair in every compact relation that cannot be avoided by fewer than
continuum many points, and its complement meets every compact set of size continuum, so the
complement is dense and connected. A continuous injection of `X` into the plane extends
continuously over a `G_δ` superset; uncountable fibres and an uncountable set of collisions
would contain Cantor sets met by `X`, so after deleting countably many points the extension is
injective on a co-countable subset of the plane. Such an injection is an embedding
(`isEmbedding_of_cocountable`): otherwise an argument with small circles and radial paths
avoiding the deleted points would almost embed the complete graph on five vertices in the plane,
which a winding-number parity count excludes (`KFive`).

The answer uses a non-locally-compact set; the locally compact variant (part 2 of the problem) is
not addressed. The printed problem was not read. No published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A planar Bernstein set with connected complement, neither open nor compact, has only
homeomorphic continuous bijections onto planar subspaces. -/
theorem proved : LelekNonseparatingPlanarContinuousBijectionHomeo := by
  obtain ⟨X, hconn, hcompact, hopen, h⟩ := exists_rigid_candidate
  refine ⟨X, hconn, hcompact, hopen, fun Y f hf hbij => ?_⟩
  obtain ⟨S, g, hS, hsub, hg, hginj, heq⟩ := h (Subtype.val ∘ f)
    (continuous_subtypeVal.comp hf) (Subtype.val_injective.comp hbij.1)
  have hgf := (isEmbedding_of_cocountable hS g hg hginj).comp (IsEmbedding.inclusion hsub)
  have hcomp : IsEmbedding (Subtype.val ∘ f) := (funext heq) ▸ hgf
  have he : IsEmbedding f := (IsEmbedding.of_comp hf continuous_subtypeVal hcomp)
  let e := ((Equiv.ofBijective f hbij).toHomeomorphOfIsInducing he.isInducing)
  exact ⟨e, fun _ => rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_022
