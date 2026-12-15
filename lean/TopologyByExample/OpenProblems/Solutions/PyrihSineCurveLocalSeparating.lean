/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.SierpinskiContinuum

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
