/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Combinatorics.Pigeonhole
import Mathlib.Tactic

/-!
# A sum of finite spaces with infinite dimension Dind

For each natural number `k` consider the singletons in a set of `k` points and the subsets with at
least `k / 2` points. The open sets are the families closed under supersets. Let `X` be the
topological sum of these finite `T₀`-spaces.

In the dimension `Dind` one removes finitely many disjoint open sets subordinate to a given finite
cover. We use the cover by the families `M c` of the sets which contain `c`. The sets contained in a
large set `W` form a space with the largest element `W`, so all but one of the removed open sets
miss it, and one step removes only sets containing a point `c` of `W`. So the number of steps is not
bounded, and the dimension of `X` is not finite. For covers with at most `m` members some member
contains at least one `m`-th of the singletons in a summand. As different summands can use different
members of the cover, one step removes at least one `m`-th of the singletons in all summands. After
a number of steps that depends only on `m` there are less than `k / 2` singletons in the `k`-th
summand. Then only singletons are left, and one more step removes them. So `Ind_m X` is finite.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SubsetSums

open QagtPartQ3

/-- The sum of the spaces of singletons and large subsets of finite sets. -/
def Space : Type :=
  {p : ℕ × Finset ℕ // p.2 ⊆ Finset.range p.1 ∧ p.2.Nonempty ∧ (p.2.card = 1 ∨ p.1 ≤ 2 * p.2.card)}

/-- The open sets are closed under supersets. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∀ y : Space, x.val.1 = y.val.1 → x.val.2 ⊆ y.val.2 → y ∈ U
  isOpen_univ _ _ _ _ _ := mem_univ _
  isOpen_inter _ _ h h' x hx y hy hy' := ⟨h x hx.1 y hy hy', h' x hx.2 y hy hy'⟩
  isOpen_sUnion _ h x hx y hy hy' := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨U, hU, h U hU x hxU y hy hy'⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    ∀ x ∈ U, ∀ y : Space, x.val.1 = y.val.1 → x.val.2 ⊆ y.val.2 → y ∈ U := Iff.rfl

theorem mem_of_isClosed {S : Set Space} (hS : IsClosed S) {x y : Space} (hy : y ∈ S)
    (h : x.val.1 = y.val.1) (h' : x.val.2 ⊆ y.val.2) : x ∈ S := by
  by_contra hx
  exact isOpen_iff.1 hS.isOpen_compl x hx y h h' hy

instance : T0Space Space := by
  refine ⟨fun x y h ↦ ?_⟩
  have hU : ∀ x : Space, IsOpen {y : Space | x.val.1 = y.val.1 ∧ x.val.2 ⊆ y.val.2} := fun x ↦
    isOpen_iff.2 fun y hy z hz hz' ↦ ⟨hy.1.trans hz, hy.2.trans hz'⟩
  have h1 := (h.mem_open_iff (hU x)).1 ⟨rfl, subset_rfl⟩
  have h2 := (h.mem_open_iff (hU y)).2 ⟨rfl, subset_rfl⟩
  exact Subtype.ext (Prod.ext h1.1 (h1.2.antisymm h2.2))

/-! ### The dimension Dind -/

theorem not_rank {R : ℕ → Set Space → Prop} (h0 : ∀ S, R 0 S → S = ∅)
    (h : ∀ (k : ℕ) (S : Set Space), R (k + 1) S →
      ∀ (r : ℕ) (U : Fin r → Set Space), (∀ i, IsOpen (U i)) → S ⊆ ⋃ i, U i →
        ∃ (s : ℕ) (V : Fin s → Set Space),
          (∀ j, IsOpen (V j) ∧ ∃ i, S ∩ V j ⊆ U i) ∧
          Pairwise (fun j₁ j₂ ↦ Disjoint (S ∩ V j₁) (S ∩ V j₂)) ∧
          R k (S \ ⋃ j, V j)) {K : ℕ} (hK : 0 < K) (l : ℕ) :
    ∀ (S : Set Space) (W : Finset ℕ), R l S → W ⊆ Finset.range (2 * K) → K + l ≤ W.card →
      ¬ ∀ x : Space, x.val.1 = 2 * K → x.val.2 ⊆ W → x ∈ S := by
  induction l with
  | zero =>
    intro S W hS hW hc hWS
    have h1 : 0 < W.card := by omega
    have h2 : 2 * K ≤ 2 * W.card := by omega
    have hx := hWS ⟨(2 * K, W), hW, Finset.card_pos.1 h1, Or.inr h2⟩ rfl subset_rfl
    rw [h0 S hS] at hx
    exact hx
  | succ l ih =>
    intro S W hS hW hc hWS
    have h1 : 0 < W.card := by omega
    have h2 : 2 * K ≤ 2 * W.card := by omega
    let w : Space := ⟨(2 * K, W), hW, Finset.card_pos.1 h1, Or.inr h2⟩
    have hwS : w ∈ S := hWS w rfl subset_rfl
    -- the cover by the sets containing a given point
    obtain ⟨s, V, hV, hd, hR⟩ := h l S hS (2 * K + 1)
      (Fin.lastCases {x | x.val.1 ≠ 2 * K} fun c ↦ {x | x.val.1 = 2 * K ∧ c.val ∈ x.val.2})
      (fun i ↦ by
        refine Fin.lastCases ?_ (fun c ↦ ?_) i
        · rw [Fin.lastCases_last]
          exact isOpen_iff.2 fun x hx y hy _ h ↦ hx (hy.trans h)
        · rw [Fin.lastCases_castSucc]
          exact isOpen_iff.2 fun x hx y hy hy' ↦ ⟨hy.symm.trans hx.1, hy' hx.2⟩)
      (fun x _ ↦ by
        by_cases hx : x.val.1 = 2 * K
        · obtain ⟨c, hc⟩ := x.property.2.1
          have hcK : c < 2 * K := hx ▸ Finset.mem_range.1 (x.property.1 hc)
          refine mem_iUnion.2 ⟨Fin.castSucc ⟨c, hcK⟩, ?_⟩
          rw [Fin.lastCases_castSucc]
          exact ⟨hx, hc⟩
        · refine mem_iUnion.2 ⟨Fin.last _, ?_⟩
          rw [Fin.lastCases_last]
          exact hx)
    have hcW : ∃ c ∈ W, ∀ j, w ∈ V j → ∀ x ∈ S ∩ V j, c ∈ x.val.2 := by
      by_cases hw : ∃ j, w ∈ V j
      · obtain ⟨j, hj⟩ := hw
        obtain ⟨i, hi⟩ := (hV j).2
        induction i using Fin.lastCases with
        | last =>
          rw [Fin.lastCases_last] at hi
          exact (hi ⟨hwS, hj⟩ rfl).elim
        | cast c =>
          rw [Fin.lastCases_castSucc] at hi
          refine ⟨c, (hi ⟨hwS, hj⟩).2, fun j' hj' ↦ ?_⟩
          obtain rfl : j' = j := by
            by_contra hne
            exact Set.disjoint_left.1 (hd hne) ⟨hwS, hj'⟩ ⟨hwS, hj⟩
          exact fun x hx ↦ (hi hx).2
      · obtain ⟨c, hc⟩ := w.property.2.1
        exact ⟨c, hc, fun j hj ↦ (hw ⟨j, hj⟩).elim⟩
    obtain ⟨c, hcW, hcV⟩ := hcW
    refine ih _ (W.erase c) hR ((Finset.erase_subset c W).trans hW) ?_ fun x hx hxW ↦ ?_
    · rw [Finset.card_erase_of_mem hcW]
      omega
    · have hxS := hWS x hx (hxW.trans (Finset.erase_subset c W))
      refine ⟨hxS, fun hxV ↦ ?_⟩
      obtain ⟨j, hj⟩ := mem_iUnion.1 hxV
      have hw : w ∈ V j := isOpen_iff.1 (hV j).1 x hj w hx (hxW.trans (Finset.erase_subset c W))
      exact Finset.notMem_erase c W (hxW (hcV j hw x ⟨hxS, hj⟩))

theorem not_dindLe (n : ℕ) : ¬ DindLe n Space := by
  rintro ⟨R, hR, h0, h⟩
  exact not_rank h0 h (Nat.succ_pos n) (n + 1) univ (Finset.range (2 * (n + 1))) hR subset_rfl
    (by rw [Finset.card_range]; omega) fun x _ _ ↦ mem_univ x

/-! ### The dimension for covers of bounded size -/

open Classical in
/-- The points whose singletons in the `k`-th summand are in `S`. -/
noncomputable def pts (S : Set Space) (k : ℕ) : Finset ℕ :=
  (Finset.range k).filter fun c ↦ ∃ x ∈ S, x.val = (k, {c})

theorem mem_pts {S : Set Space} {k c : ℕ} : c ∈ pts S k ↔ ∃ x ∈ S, x.val = (k, {c}) := by
  classical
  simp only [pts, Finset.mem_filter, Finset.mem_range, and_iff_right_iff_imp]
  rintro ⟨x, -, hx⟩
  have := x.property.1
  rw [hx] at this
  exact Finset.mem_range.1 (this (Finset.mem_singleton_self c))

theorem mem_pts_of_mem {S : Set Space} (hS : IsClosed S) {x : Space} (hx : x ∈ S) {c : ℕ}
    (hc : c ∈ x.val.2) : c ∈ pts S x.val.1 := by
  refine mem_pts.2 ⟨⟨(x.val.1, {c}), ?_, Finset.singleton_nonempty c, Or.inl
    (Finset.card_singleton c)⟩, mem_of_isClosed hS hx rfl ?_, rfl⟩
  · exact Finset.singleton_subset_iff.2 (x.property.1 hc)
  · exact Finset.singleton_subset_iff.2 hc

theorem pts_empty (k : ℕ) : pts ∅ k = ∅ :=
  Finset.eq_empty_of_forall_notMem fun c hc ↦ by
    obtain ⟨x, hx, -⟩ := mem_pts.1 hc
    exact hx

/-- The ranks for covers with at most `m` members. -/
def Rank (q : ℝ) (t : ℕ) : ℕ → Set Space → Prop
  | 0, S => S = ∅
  | l + 1, S => IsClosed S ∧ ∀ k : ℕ, q ^ l * ((pts S k).card : ℝ) ≤ q ^ t * k

theorem rank_empty {q : ℝ} (hq : 0 ≤ q) (t l : ℕ) : Rank q t l ∅ := by
  cases l with
  | zero => rfl
  | succ l =>
    refine ⟨isClosed_empty, fun k ↦ ?_⟩
    rw [pts_empty]
    simp only [Finset.card_empty, Nat.cast_zero, mul_zero]
    positivity

theorem indMLe {m : ℕ} (hm : 2 ≤ m) : ∃ t, IndMLe m t Space := by
  classical
  have hm0 : (0 : ℝ) < m := by positivity
  let q : ℝ := 1 - 1 / m
  have hq0 : 0 ≤ q := by
    have : (1 : ℝ) / m ≤ 1 := (div_le_one hm0).2 (by exact_mod_cast (by omega : 1 ≤ m))
    simp only [q]
    linarith
  have hq1 : q < 1 := by
    have : 0 < (1 : ℝ) / m := by positivity
    simp only [q]
    linarith
  obtain ⟨t, ht⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < 1 / 2 by norm_num) hq1
  refine ⟨t, Rank q t, ⟨isClosed_univ, fun k ↦ ?_⟩, fun S hS ↦ hS, ?_⟩
  · have : (pts univ k).card ≤ k := by
      exact (Finset.card_le_card (Finset.filter_subset _ (Finset.range k))).trans
        (Finset.card_range k).le
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast this) (pow_nonneg hq0 t)
  rintro l S ⟨hS, hc⟩ r U hrm hU hSU
  rcases r.eq_zero_or_pos with rfl | hr
  · obtain rfl : S = ∅ := by simpa using hSU
    exact ⟨0, fun _ ↦ ∅, fun j ↦ j.elim0, fun j ↦ j.elim0, by
      simpa using rank_empty hq0 t l⟩
  have : Nonempty (Fin r) := ⟨⟨0, hr⟩⟩
  -- colours of the singletons
  have hcol : ∀ k c, ∃ i : Fin r, c ∈ pts S k →
      ∀ y : Space, y.val.1 = k → c ∈ y.val.2 → y ∈ U i := fun k c ↦ by
    by_cases hck : c ∈ pts S k
    · obtain ⟨x, hx, hxk⟩ := mem_pts.1 hck
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hSU hx)
      refine ⟨i, fun _ y hy hcy ↦ isOpen_iff.1 (hU i) x hi y ?_ ?_⟩
      · rw [hxk, hy]
      · rw [hxk]
        exact Finset.singleton_subset_iff.2 hcy
    · exact ⟨Classical.arbitrary _, fun h ↦ (hck h).elim⟩
  choose col hcol using hcol
  cases l with
  | zero =>
    -- only singletons are left
    have hcard : ∀ x ∈ S, x.val.2.card = 1 := fun x hx ↦ by
      refine x.property.2.2.resolve_right fun h ↦ ?_
      have h1 : x.val.2.card ≤ (pts S x.val.1).card :=
        Finset.card_le_card fun c hc ↦ mem_pts_of_mem hS hx hc
      have h2 := hc x.val.1
      rw [pow_zero, one_mul] at h2
      have h3 : (x.val.1 : ℝ) ≤ 2 * (pts S x.val.1).card := by
        exact_mod_cast h.trans (Nat.mul_le_mul_left 2 h1)
      have h4 : 0 < (x.val.1 : ℝ) := by
        obtain ⟨c, hc⟩ := x.property.2.1
        exact_mod_cast (Nat.zero_le c).trans_lt (Finset.mem_range.1 (x.property.1 hc))
      nlinarith
    refine ⟨r, fun i ↦ {y | ∃ c ∈ pts S y.val.1, col y.val.1 c = i ∧ c ∈ y.val.2}, fun i ↦
      ⟨isOpen_iff.2 ?_, i, ?_⟩, fun i j hij ↦ Set.disjoint_left.2 ?_, ?_⟩
    · rintro x ⟨c, hc, hci, hcx⟩ y hy hy'
      exact ⟨c, hy ▸ hc, hy ▸ hci, hy' hcx⟩
    · rintro x ⟨-, c, hc, rfl, hcx⟩
      exact hcol _ c hc x rfl hcx
    · rintro x ⟨hx, c, -, hci, hcx⟩ ⟨-, d, -, hdj, hdx⟩
      obtain ⟨e, he⟩ := Finset.card_eq_one.1 (hcard x hx)
      rw [he, Finset.mem_singleton] at hcx hdx
      exact hij (by rw [← hci, ← hdj, hcx, hdx])
    · refine sdiff_eq_empty.2 fun x hx ↦ ?_
      obtain ⟨c, hc⟩ := x.property.2.1
      exact mem_iUnion.2 ⟨col x.val.1 c, c, mem_pts_of_mem hS hx hc, rfl, hc⟩
  | succ l =>
    -- the most frequent colour in each summand
    have hmaj : ∀ k, ∃ i, ((pts S k).card : ℝ) / m ≤ ((pts S k).filter (col k · = i)).card :=
      fun k ↦ by
        have hr0 : (0 : ℝ) < r := by exact_mod_cast hr
        obtain ⟨i, -, hi⟩ := Finset.exists_le_card_fiber_of_nsmul_le_card_of_maps_to
          (s := pts S k) (t := Finset.univ) (f := col k) (b := ((pts S k).card : ℝ) / r)
          (fun _ _ ↦ Finset.mem_univ _) Finset.univ_nonempty (by
            rw [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_div_cancel₀ _ hr0.ne'])
        exact ⟨i, (div_le_div_of_nonneg_left (Nat.cast_nonneg _) hr0
          (by exact_mod_cast hrm)).trans hi⟩
    choose maj hmaj using hmaj
    let V (i : Fin r) : Set Space :=
      {y | maj y.val.1 = i ∧ ∃ c ∈ pts S y.val.1, col y.val.1 c = i ∧ c ∈ y.val.2}
    have hV : ∀ i, IsOpen (V i) := fun i ↦ isOpen_iff.2 (by
      rintro x ⟨hi, c, hc, hci, hcx⟩ y hy hy'
      exact ⟨hy ▸ hi, c, hy ▸ hc, hy ▸ hci, hy' hcx⟩)
    refine ⟨r, V, fun i ↦ ⟨hV i, i, ?_⟩, fun i j hij ↦ Set.disjoint_left.2 ?_,
      hS.sdiff (isOpen_iUnion hV), fun k ↦ ?_⟩
    · rintro x ⟨-, -, c, hc, rfl, hcx⟩
      exact hcol _ c hc x rfl hcx
    · rintro x ⟨-, hi, -⟩ ⟨-, hj, -⟩
      exact hij (hi.symm.trans hj)
    · have h1 : pts (S \ ⋃ i, V i) k ⊆ (pts S k).filter (col k · ≠ maj k) := fun c hc ↦ by
        obtain ⟨x, ⟨hx, hxV⟩, hxk⟩ := mem_pts.1 hc
        have hck : c ∈ pts S k := mem_pts.2 ⟨x, hx, hxk⟩
        refine Finset.mem_filter.2 ⟨hck, fun h ↦ hxV (mem_iUnion.2 ⟨maj k, ?_⟩)⟩
        have hk : x.val.1 = k := congrArg Prod.fst hxk
        have hc' : c ∈ x.val.2 := by
          rw [hxk]
          exact Finset.mem_singleton_self c
        exact ⟨congrArg maj hk, c, hk.symm ▸ hck, hk.symm ▸ h, hc'⟩
      have h2 : ((pts (S \ ⋃ i, V i) k).card : ℝ) ≤ q * (pts S k).card := by
        have h3 := Finset.card_filter_add_card_filter_not (s := pts S k) (col k · = maj k)
        have h3' : (((pts S k).filter (col k · = maj k)).card : ℝ) +
          ((pts S k).filter (col k · ≠ maj k)).card = (pts S k).card := by exact_mod_cast h3
        have h4 : ((pts (S \ ⋃ i, V i) k).card : ℝ) ≤
          ((pts S k).filter (col k · ≠ maj k)).card := by exact_mod_cast Finset.card_le_card h1
        have h5 := hmaj k
        have h6 : q * (pts S k).card = (pts S k).card - (pts S k).card / m := by
          simp only [q]
          ring
        rw [h6]
        linarith
      calc q ^ l * ((pts (S \ ⋃ i, V i) k).card : ℝ)
          ≤ q ^ l * (q * (pts S k).card) := mul_le_mul_of_nonneg_left h2 (pow_nonneg hq0 l)
        _ = q ^ (l + 1) * (pts S k).card := by ring
        _ ≤ q ^ t * k := hc k

/-- TBE-OP-3662: there is a `T₀`-space `X` such that for every `m ≥ 2` the dimension `Ind_m X` is
less than `Dind X`. -/
theorem op3662 : ChatyrkoT0SpaceAllIndMLtDind :=
  ⟨Space, inferInstance, inferInstance, fun _ hm ↦
    (indMLe hm).imp fun n hn ↦ ⟨hn, not_dindLe n⟩⟩

end TopologyByExample.OpenProblems.Resolved.SubsetSums
