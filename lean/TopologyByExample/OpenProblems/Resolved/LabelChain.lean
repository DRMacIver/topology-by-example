/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LabelRows
public import TopologyByExample.OpenProblems.Resolved.RowVariation

/-!
# Matrices of linear maps along chains of labels

We consider the rows of a continuous linear map between the function spaces of two spaces of
labelled points. Near the point `infty` the rows are bounded, and they do not connect points close
to `infty` with points of the same label which are far away. If a label is replaced by a suitable
label whose sequence is longer by one term, then the entries at finitely many positions change by an
amount which is controlled by the increase of the remaining mass of the rows.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

open Classical in
/-- The point `pt j i` as an element of the subspace. -/
@[expose] noncomputable def ptS (K : ℕ → ℕ) (j : ℕ) (i : Idx) : sub K :=
  if h : pt j i ∈ sub K then ⟨pt j i, h⟩ else ⟨infty, infty_mem_sub K⟩

theorem ptS_val {K : ℕ → ℕ} {j : ℕ} {i : Idx} (h : (cls i).2.length ≤ K j) :
    (ptS K j i : Pts) = pt j i := by
  rw [ptS, dite_eq_left (pt_mem_sub.2 h)]

variable {K K' : ℕ → ℕ} {a : sub K → sub K' →₀ ℝ}

/-- Points close to `infty` are not connected with points of the same label which are far away. -/
theorem exists_escape (ha : IsRows a) (p : ℕ) : ∃ q ≥ p, ∃ t₀, ∀ i j k, t₀ ≤ (cls i).1 →
    q ≤ height (cls i).1 j → mat a (pt j i) (pt k i) ≠ 0 → p ≤ height (cls i).1 k := by
  by_contra! h
  choose i j k ht hq hne hp using fun n ↦ h (n + p) (Nat.le_add_left _ _) n
  have hu : Tendsto (fun n ↦ (⟨_, (mem_of_mat_ne_zero (hne n)).1⟩ : sub K)) atTop
      (𝓝 ⟨infty, infty_mem_sub K⟩) := by
    rw [tendsto_subtype_rng, tendsto_infty]
    refine squeeze_zero (fun _ ↦ size_nonneg _) (fun n ↦ ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num))
    rw [size_pt]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) ((Nat.le_add_right _ _).trans (hq n))
  let U (n : ℕ) : Set Pts := {w | ∃ i', w = pt (k n) i' ∧ (cls i').1 = (cls (i n)).1}
  have hU (n : ℕ) : U n ∈ 𝓝 (pt (k n) (i n)) := (tendsto_pt.1 (tendsto_id (x := 𝓝 _))).1
  have hf : LocallyFinite U := fun w ↦ by
    rcases w.cases with rfl | ⟨j', i', rfl⟩
    · have h0 : Iio ((1 / 2 : ℝ) ^ p) ∈ 𝓝 (size infty) := Iio_mem_nhds (by
        rw [size_infty]
        positivity)
      refine ⟨_, continuous_size.continuousAt h0, Set.finite_empty.subset ?_⟩
      rintro n ⟨w, ⟨i', h1, h2⟩, h3⟩
      subst h1
      have h4 : (1 / 2 : ℝ) ^ height (cls i').1 (k n) < (1 / 2) ^ p := h3
      rw [h2] at h4
      exact absurd h4 (not_lt.2 (pow_le_pow_of_le_one (by norm_num) (by norm_num) (hp n).le))
    · refine ⟨_, (tendsto_pt.1 (tendsto_id (x := 𝓝 (pt j' i')))).1,
        (finite_Iic (cls i').1).subset ?_⟩
      rintro n ⟨w, ⟨i₁, h1, h2⟩, i₂, h3, h4⟩
      change w = _ at h3
      rw [h1] at h3
      have h5 := (pt_inj.1 h3).2
      subst h5
      rw [mem_Iic, ← h4, h2]
      exact ht n
  refine ha.not_locallyFinite hu (x := fun n ↦ ⟨_, (mem_of_mat_ne_zero (hne n)).2⟩)
    (fun n ↦ ?_) (U := fun n ↦ Subtype.val ⁻¹' U n)
    (fun n ↦ continuous_subtypeVal.continuousAt (hU n))
    (hf.preimage_continuous continuous_subtypeVal)
  rw [← mat_eq]
  exact hne n

/-- The rows are bounded near `infty`. -/
theorem exists_bound_near (ha : IsRows a) : ∃ (q : ℕ) (C : ℝ), ∀ w : sub K,
    size w ≤ (1 / 2) ^ q → ∑ x ∈ (a w).support, |a w x| ≤ C := by
  by_contra! h
  choose w hw hC using fun n : ℕ ↦ h n n
  have hu : Tendsto w atTop (𝓝 ⟨infty, infty_mem_sub K⟩) := by
    rw [tendsto_subtype_rng, tendsto_infty]
    exact squeeze_zero (fun _ ↦ size_nonneg _) hw
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
  obtain ⟨C, hC'⟩ := ha.exists_bound hu
  obtain ⟨n, hn⟩ := exists_nat_ge C
  linarith [hC n, hC' n]

theorem abs_mat_le {C : ℝ} (hC0 : 0 ≤ C) {w w' : Pts}
    (hC : ∀ h : w ∈ sub K, ∑ x ∈ (a ⟨w, h⟩).support, |a ⟨w, h⟩ x| ≤ C) : |mat a w w'| ≤ C := by
  by_cases h : mat a w w' = 0
  · rwa [h, abs_zero]
  · obtain ⟨h1, h2⟩ := mem_of_mat_ne_zero h
    refine le_trans ?_ (hC h1)
    have h3 := mat_eq a ⟨w, h1⟩ ⟨w', h2⟩
    simp only at h3
    rw [h3] at h ⊢
    exact Finset.single_le_sum (f := fun x ↦ |a ⟨w, h1⟩ x|) (fun _ _ ↦ abs_nonneg _)
      (Finsupp.mem_support_iff.2 h)

open Classical in
/-- The mass of the row of `pt j i` outside of the points with label `i` and positions in `Ω`. -/
@[expose] noncomputable def mass (a : sub K → sub K' →₀ ℝ) (Ω : Finset ℕ) (i : Idx) (j : ℕ) : ℝ :=
  massOff (a (ptS K j i)) (Ω.image fun k ↦ ptS K' k i)

theorem mat_eq_ptS {i : Idx} {j k : ℕ} (hj : (cls i).2.length ≤ K j)
    (hk : (cls i).2.length ≤ K' k) : mat a (pt j i) (pt k i) = a (ptS K j i) (ptS K' k i) := by
  rw [← mat_eq, ptS_val hj, ptS_val hk]

/-- The mass increases along suitable extensions of a label. -/
theorem eventually_mass (ha : IsRows a) {i : Idx} {Ω : Finset ℕ}
    (hK : ∀ j ∈ Ω, (cls i).2.length + 1 ≤ K j) (hK' : ∀ j ∈ Ω, (cls i).2.length + 1 ≤ K' j)
    {g : ℕ → Idx} (hg : ∀ n, cls (g n) = ((cls i).1, (cls i).2 ++ [n])) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in near (lab i), ∀ j ∈ Ω, mass a Ω i j + ∑ k ∈ Ω,
      |mat a (pt j (g n)) (pt k (g n)) - mat a (pt j i) (pt k i)| - ε ≤ mass a Ω (g n) j := by
  have hlen (n : ℕ) : (cls (g n)).2.length = (cls i).2.length + 1 := by simp [hg]
  have hlim {L : ℕ → ℕ} {j : ℕ} (hL : (cls i).2.length + 1 ≤ L j) :
      Tendsto (fun n ↦ ptS L j (g n)) (near (lab i)) (𝓝 (ptS L j i)) := by
    rw [tendsto_subtype_rng, ptS_val (by omega)]
    refine (tendsto_child hg j).congr fun n ↦ (ptS_val ?_).symm
    rwa [hlen]
  refine (Finset.eventually_all Ω).2 fun j hj ↦ ?_
  have h1 := ha.variation (hlim (hK j hj)) Ω (v := fun k ↦ ptS K' k i) (fun k hk k' hk' h ↦ ?_)
    (w := fun n k ↦ ptS K' k (g n)) (fun k hk ↦ hlim (hK' k hk)) hε
  · filter_upwards [h1] with n hn
    refine le_trans (le_of_eq ?_) (hn.trans (le_of_eq (by unfold mass; congr!)))
    refine congrArg (· - ε) (congrArg₂ _ (by unfold mass; congr!)
      (Finset.sum_congr rfl fun k hk ↦ ?_))
    have h2 := hK j hj
    have h3 := hK' k hk
    rw [mat_eq_ptS (by rwa [hlen]) (by rwa [hlen]), mat_eq_ptS (by omega) (by omega)]
  · have h2 := congrArg Subtype.val h
    have h3 := hK' k hk
    have h4 := hK' k' hk'
    simp only at h2
    rw [ptS_val (by omega), ptS_val (by omega)] at h2
    exact (pt_inj.1 h2).1

end TopologyByExample.OpenProblems.Resolved.MutualClosed
