/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Matrix
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Detecting uniform matrix tails by convergence on subsets

We prove the matrix test used in the argument of Koszmider and Laustsen on operators on
almost disjoint spaces. Baire category supplies a cylinder on which a single cutoff works
in the Cauchy criterion. Varying finitely many columns in that cylinder bounds the tail
of any late row by comparison with one fixed row. Applying convergence on a tail of the
original set then gives convergence of the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology

variable {M : ℕ → ℕ → ℝ} {D : Set ℕ}

private def rowSum (M : ℕ → ℕ → ℝ) (B : Set ℕ) (k : ℕ) : ℝ :=
  ∑' n, B.indicator (M k) n

private theorem abs_summable (h : BoundedRows M) (k : ℕ) :
    Summable fun n ↦ |M k n| := by
  obtain ⟨C, hC⟩ := h
  exact summable_of_sum_le (fun _ ↦ abs_nonneg _) (hC k)

private theorem rowSum_union (h : BoundedRows M) {B : Set ℕ} {s : Finset ℕ}
    (hd : Disjoint B ↑s) (k : ℕ) :
    rowSum M (B ∪ ↑s) k = rowSum M B k + ∑ n ∈ s, M k n := by
  have hm := (abs_summable h k).of_abs
  unfold rowSum
  rw [indicator_union_of_disjoint hd, (hm.indicator B).tsum_add (hm.indicator ↑s),
    ← tsum_subtype (↑s : Set ℕ)]
  exact congrArg (_ + ·) (s.tsum_subtype (M k))

private theorem rows_close (ha : ∀ B ⊆ D, B.Infinite → Accepts M B)
    {B : Set ℕ} (hB : B ⊆ D) {δ : ℝ} (hδ : 0 < δ) :
    ∃ N : ℕ, ∀ k ∈ B, ∀ l ∈ B, N ≤ k → N ≤ l →
      |rowSum M B k - rowSum M B l| ≤ δ := by
  rcases B.finite_or_infinite with hf | hi
  · obtain ⟨m, hm⟩ := hf.bddAbove
    exact ⟨m + 1, fun k hk _ _ hmk _ ↦ False.elim ((hm hk).not_gt hmk)⟩
  obtain ⟨c, hc⟩ := ha B hB hi
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_inf_principal.mp
    (Metric.tendsto_nhds.mp hc _ (half_pos hδ)))
  refine ⟨N, fun k hk l hl hnk hnl ↦ ?_⟩
  rw [← Real.dist_eq]
  exact (dist_triangle_right _ _ c).trans
    ((add_le_add (hN _ hnk hk).le (hN _ hnl hl).le).trans_eq (add_halves δ))

private def mask (D : Set ℕ) (x : ℕ → Bool) : Set ℕ := {n | n ∈ D ∧ x n = true}

private theorem continuous_rowSum (h : BoundedRows M) (D : Set ℕ) (k : ℕ) :
    Continuous fun x ↦ rowSum M (mask D x) k := by
  classical
  refine continuous_tsum (f := fun n x ↦ (mask D x).indicator (M k) n) ?_
    (abs_summable h k) ?_
  · intro n
    let f : Bool → ℝ := fun b ↦ if n ∈ D ∧ b = true then M k n else 0
    have hc : Continuous f := continuous_of_discreteTopology
    convert hc.comp (continuous_apply (A := fun _ : ℕ ↦ Bool) n) using 1
    funext x
    by_cases hx : n ∈ D ∧ x n = true <;> simp [f, Set.indicator, mask, hx]
  · intro n x
    by_cases hn : n ∈ mask D x
    · rw [indicator_of_mem hn, Real.norm_eq_abs]
    · rw [indicator_of_notMem hn, norm_zero]
      exact abs_nonneg _

private def testSet (M : ℕ → ℕ → ℝ) (D : Set ℕ) (δ : ℝ) (N : ℕ) : Set (ℕ → Bool) :=
  {x | ∀ k ∈ D, ∀ l ∈ D, N ≤ k → N ≤ l → x k ≠ true ∨ x l ≠ true ∨
    |rowSum M (mask D x) k - rowSum M (mask D x) l| ≤ δ}

private theorem isClosed_testSet (h : BoundedRows M) (D : Set ℕ) (δ : ℝ) (N : ℕ) :
    IsClosed (testSet M D δ N) := by
  unfold testSet
  simp only [Set.ofPred_forall]
  refine isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun l ↦
    isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ ?_
  have hc (i : ℕ) : IsClosed {x : ℕ → Bool | x i ≠ true} :=
    (isClosed_discrete {b : Bool | b ≠ true}).preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) i)
  exact (hc k).union ((hc l).union
    (isClosed_le ((continuous_rowSum h D k).sub (continuous_rowSum h D l)).abs
      continuous_const))

private theorem testSet_cover (ha : ∀ B ⊆ D, B.Infinite → Accepts M B)
    {δ : ℝ} (hδ : 0 < δ) : ⋃ N, testSet M D δ N = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨N, hN⟩ := rows_close ha (B := mask D x) (fun _ hn ↦ hn.1) hδ
  refine mem_iUnion.mpr ⟨N, fun k hk l hl hnk hnl ↦ ?_⟩
  by_cases hxk : x k = true
  · by_cases hxl : x l = true
    · exact Or.inr (Or.inr (hN k ⟨hk, hxk⟩ l ⟨hl, hxl⟩ hnk hnl))
    · exact Or.inr (Or.inl hxl)
  · exact Or.inl hxk

/-- After a fixed prefix is prescribed, every choice of later coordinates passes
the same Cauchy test. -/
private theorem uniform_prefix (h : BoundedRows M)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (N : ℕ) (P : Set ℕ), P ⊆ Iio N ∧ ∀ B ⊆ D ∩ Ici N, ∀ k ∈ B, ∀ l ∈ B,
      |rowSum M (P ∪ B) k - rowSum M (P ∪ B) l| ≤ δ := by
  classical
  obtain ⟨m, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (isClosed_testSet h D δ) (testSet_cover ha hδ)
  obtain ⟨_, ⟨z, r, rfl⟩, _, hsub⟩ := (PiNat.isTopologicalBasis_cylinders
    (fun _ ↦ Bool)).exists_subset_of_mem_open hx isOpen_interior
  let N := max m r
  refine ⟨N, mask D z ∩ Iio N, inter_subset_right, fun B hB k hk l hl ↦ ?_⟩
  let y : ℕ → Bool := fun n ↦ if n < N then z n else decide (n ∈ B)
  have hy : y ∈ testSet M D δ m := interior_subset (hsub (PiNat.mem_cylinder_iff.mpr
    fun n hn ↦ ite_eq_left (show n < N from hn.trans_le (le_max_right _ _))))
  have he (n : ℕ) (hn : n ∈ B) : y n = true := by
    simp [y, not_lt.mpr (show N ≤ n from (hB hn).2), hn]
  have hm : mask D y = mask D z ∩ Iio N ∪ B := by
    ext n
    by_cases hn : n < N
    · have hnb : n ∉ B := fun h' ↦ hn.not_ge (hB h').2
      simp [mask, y, hn, hnb]
    · by_cases hb : n ∈ B
      · simp [mask, y, hn, hb, (hB hb).1]
      · simp [mask, y, hn, hb]
  rw [← hm]
  exact ((hy k (hB hk).1 l (hB hl).1 ((le_max_left _ _).trans (hB hk).2)
    ((le_max_left _ _).trans (hB hl).2)).resolve_left (not_not.mpr (he k hk))).resolve_left
      (not_not.mpr (he l hl))

private theorem small_row (h : BoundedRows M) (k : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ t in atTop, ∀ s : Finset ℕ, (∀ n ∈ s, t ≤ n) → ∑ n ∈ s, |M k n| ≤ δ := by
  obtain ⟨F, hF⟩ := summable_iff_vanishing_norm.mp (abs_summable h k) δ hδ
  obtain ⟨m, hm⟩ := F.bddAbove
  filter_upwards [eventually_gt_atTop m] with t ht s hs
  have hd : Disjoint s F := Finset.disjoint_left.mpr fun n hn hnf ↦
    ht.not_ge ((hs n hn).trans (hm hnf))
  exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans (hF s hd).le)

/-- Vary the coordinates in a finite set avoiding both row numbers. -/
private theorem compare_rows (h : BoundedRows M) {N k l : ℕ} {P : Set ℕ} {δ : ℝ}
    (hp : P ⊆ Iio N) (hu : ∀ B ⊆ D ∩ Ici N, ∀ k ∈ B, ∀ l ∈ B,
      |rowSum M (P ∪ B) k - rowSum M (P ∪ B) l| ≤ δ)
    (hk : k ∈ D ∩ Ici N) (hl : l ∈ D ∩ Ici N) {s : Finset ℕ}
    (hs : ∀ n ∈ s, n ∈ D ∩ Ici N ∧ n ≠ k ∧ n ≠ l) (hlow : |∑ n ∈ s, M l n| ≤ δ) :
    |∑ n ∈ s, M k n| ≤ 3 * δ := by
  have hpairs : {k, l} ⊆ D ∩ Ici N := by
    simp only [insert_subset_iff, singleton_subset_iff]
    exact ⟨hk, hl⟩
  have hd : Disjoint (P ∪ {k, l}) (↑s : Set ℕ) := by
    refine Set.disjoint_left.mpr fun n hn hns ↦ ?_
    obtain ⟨⟨_, hnN⟩, hnk, hnl⟩ := hs n hns
    rcases hn with hn | hn
    · exact (show n < N from hp hn).not_ge hnN
    · exact hn.elim hnk hnl
  have h₁ := hu {k, l} hpairs k (by simp) l (by simp)
  have h₂ := hu ({k, l} ∪ ↑s) (union_subset hpairs (fun n hn ↦ (hs n hn).1))
    k (by simp) l (by simp)
  rw [← union_assoc, rowSum_union h hd, rowSum_union h hd] at h₂
  rw [abs_le] at h₁ h₂ hlow ⊢
  constructor <;> linarith

private theorem abs_sum_bound {f : ℕ → ℝ} {s : Finset ℕ} {b : ℝ}
    (h : ∀ t ⊆ s, |∑ n ∈ t, f n| ≤ b) : ∑ n ∈ s, |f n| ≤ b + b := by
  rw [← Finset.sum_filter_add_sum_filter_not s (fun n ↦ 0 ≤ f n)]
  apply add_le_add
  · have he : ∑ n ∈ s with 0 ≤ f n, |f n| = ∑ n ∈ s with 0 ≤ f n, f n :=
      Finset.sum_congr rfl fun _ hn ↦ abs_of_nonneg (Finset.mem_filter.mp hn).2
    rw [he]
    exact (le_abs_self _).trans (h _ (Finset.filter_subset _ _))
  · have he : ∑ n ∈ s with ¬0 ≤ f n, |f n| = ∑ n ∈ s with ¬0 ≤ f n, -f n :=
      Finset.sum_congr rfl fun _ hn ↦ abs_of_neg (not_le.mp (Finset.mem_filter.mp hn).2)
    rw [he, Finset.sum_neg_distrib]
    exact (neg_le_abs _).trans (h _ (Finset.filter_subset _ _))

private theorem tails_of_accepts (h : BoundedRows M) (hD : D.Infinite)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) : Tails M D D := by
  intro ε hε
  let δ := ε / 6
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨N, P, hp, hu⟩ := uniform_prefix h ha hδ
  obtain ⟨l, hl, hNl⟩ := hD.exists_gt N
  have hrows : ∀ᶠ t in atTop, ∀ k ∈ Iic l, ∀ s : Finset ℕ,
      (∀ n ∈ s, t ≤ n) → ∑ n ∈ s, |M k n| ≤ δ :=
    (finite_Iic l).eventually_all.mpr fun k _ ↦ small_row h k hδ
  obtain ⟨t, hlt, ht⟩ := ((eventually_gt_atTop l).and hrows).exists
  refine ⟨t, fun k hk s hs ↦ ?_⟩
  rcases le_or_gt k l with hkl | hlk
  · exact (ht k hkl s fun n hn ↦ (hs n hn).2.1).trans (by unfold δ; linarith)
  refine (abs_sum_bound (b := 3 * δ) ?_).trans (by unfold δ; linarith)
  intro u hu'
  refine compare_rows h hp hu ⟨hk, hNl.le.trans hlk.le⟩ ⟨hl, hNl.le⟩ ?_ ?_
  · intro n hn
    obtain ⟨hnD, htn, hnk⟩ := hs n (hu' hn)
    exact ⟨⟨hnD, hNl.le.trans (hlt.le.trans htn)⟩, hnk, (hlt.trans_le htn).ne'⟩
  · exact (Finset.abs_sum_le_sum_abs _ _).trans
      (ht l (mem_Iic.mpr le_rfl) u fun n hn ↦ (hs n (hu' hn)).2.1)

private theorem rowSum_diag (h : BoundedRows M) {B : Set ℕ} {k : ℕ} (hk : k ∈ B)
    {δ : ℝ} (ht : ∀ s : Finset ℕ, (∀ n ∈ s, n ∈ B ∧ n ≠ k) → ∑ n ∈ s, |M k n| ≤ δ) :
    |rowSum M B k - M k k| ≤ δ := by
  classical
  let E := B \ {k}
  have hd : Disjoint E (↑({k} : Finset ℕ) : Set ℕ) := by
    rw [Finset.coe_singleton]
    exact disjoint_sdiff_left
  have he := rowSum_union h hd k
  rw [Finset.coe_singleton, show E ∪ {k} = B from
    sdiff_union_of_subset (singleton_subset_iff.mpr hk), Finset.sum_singleton] at he
  rw [he, add_sub_cancel_right]
  have hl : Tendsto (fun s : Finset ℕ ↦ ∑ n ∈ s, E.indicator (M k) n) atTop
      (𝓝 (rowSum M E k)) := ((abs_summable h k).of_abs.indicator E).hasSum
  refine le_of_tendsto hl.abs (Eventually.of_forall fun s ↦ ?_)
  have hs : ∑ n ∈ s, E.indicator (M k) n = ∑ n ∈ s with n ∈ E, M k n := by
    rw [Finset.sum_filter]
    exact Finset.sum_congr rfl fun n _ ↦ by
      by_cases hn : n ∈ E <;> simp [hn]
  rw [hs]
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    (ht _ fun n hn ↦ (Finset.mem_filter.mp hn).2)

private theorem diag_of_tails (h : BoundedRows M) (hD : D.Infinite)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) (ht : Tails M D D) :
    ∃ c : ℝ, Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 D) (𝓝 c) := by
  have hn : NeBot (atTop ⊓ 𝓟 D) := by
    refine frequently_mem_iff_neBot.mp (frequently_atTop.mpr fun m ↦ ?_)
    obtain ⟨k, hk, hmk⟩ := hD.exists_gt m
    exact ⟨k, hmk.le, hk⟩
  apply CompleteSpace.complete
  refine Metric.cauchy_iff.mpr ⟨inferInstance, fun ε hε ↦ ?_⟩
  have hδ : 0 < ε / 4 := by positivity
  obtain ⟨t, ht⟩ := ht _ hδ
  let B := D ∩ Ici t
  obtain ⟨N, hN⟩ := rows_close ha (B := B) inter_subset_left hδ
  have hmem : B ∩ Ici N ∈ atTop ⊓ 𝓟 D := by
    rw [mem_inf_principal, mem_atTop_sets]
    exact ⟨max t N, fun k hk hkd ↦ ⟨⟨hkd, (le_max_left _ _).trans hk⟩,
      (le_max_right _ _).trans hk⟩⟩
  have he (k : ℕ) (hk : k ∈ B) : |rowSum M B k - M k k| ≤ ε / 4 :=
    rowSum_diag h hk fun s hs ↦ ht k hk.1 s fun n hn ↦
      ⟨(hs n hn).1.1, (hs n hn).1.2, (hs n hn).2⟩
  refine ⟨_, image_mem_map hmem, ?_⟩
  rintro _ ⟨k, ⟨hk, hnk⟩, rfl⟩ _ ⟨l, ⟨hl, hnl⟩, rfl⟩
  have hc := hN k hk l hl hnk hnl
  rw [Real.dist_eq, abs_lt]
  have hx := abs_le.mp (he k hk)
  have hy := abs_le.mp (he l hl)
  rw [abs_le] at hc
  constructor <;> linarith

/-- Convergence of restricted row sums on every infinite subset forces diagonal
convergence and uniform off-diagonal tails on the whole set. -/
public theorem good_of_accepts {M : ℕ → ℕ → ℝ} (h : BoundedRows M) {D : Set ℕ} (hD : D.Infinite)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) : Good M D := by
  have ht := tails_of_accepts h hD ha
  exact ⟨diag_of_tails h hD ha ht, ht⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
