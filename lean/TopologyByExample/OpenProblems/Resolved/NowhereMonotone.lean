/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Algebra.InfiniteSum.TsumUniformlyOn
import Mathlib.Tactic

/-!
# Nowhere monotone functions and connected level sets

A lacunary cosine series gives a continuous map of the unit interval onto itself with a strict dip
in every interval. Such a function has no approximate sections with connected level sets: if the
preimages under `f` of the intervals in `[p, q]` are connected, then no map `ρ` to the unit
interval satisfies `φ ∘ ρ ≈ f` with an error below a bound which depends only on `φ`, `p`, `q`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Real

namespace TopologyByExample.OpenProblems.Resolved.NowhereMonotone

/-- The function dips strictly in each interval. -/
@[expose] public def Dips (φ : ℝ → ℝ) : Prop :=
  ∀ u v : ℝ, u < v → ∃ x y z, u ≤ x ∧ x < y ∧ y < z ∧ z ≤ v ∧ φ y < φ x ∧ φ y < φ z

private noncomputable def w (x : ℝ) : ℝ := ∑' n : ℕ, (1 / 2) ^ n * cos (12 ^ n * π * x)

private theorem summable_w (x : ℝ) :
    Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * cos (12 ^ n * π * x) := by
  refine Summable.of_norm_bounded summable_geometric_two fun n ↦ ?_
  rw [norm_mul, norm_pow, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]
  exact mul_le_of_le_one_right (by positivity) (abs_cos_le_one _)

private theorem continuous_w : Continuous w := by
  refine continuous_tsum (u := fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) (fun n ↦ by fun_prop)
    summable_geometric_two fun n x ↦ ?_
  rw [norm_mul, norm_pow, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]
  exact mul_le_of_le_one_right (by positivity) (abs_cos_le_one _)

/-- Between neighbouring points of the grid of order `m`, the term of order `m` dominates. -/
private theorem w_lt (m : ℕ) (j k : ℤ) (hjk : |(j : ℝ) - k| = 1)
    (hj : cos (j * π) = 1) (hk : cos (k * π) = -1) : w (k / 12 ^ m) < w (j / 12 ^ m) := by
  have h12 : (12 : ℝ) ^ m ≠ 0 := by positivity
  have hhigh (i : ℤ) (n : ℕ) (hn : m < n) : cos (12 ^ n * π * (i / 12 ^ m)) = 1 := by
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_lt hn
    have : (12 : ℝ) ^ (m + l + 1) * π * (i / 12 ^ m) = ((6 * 12 ^ l * i : ℤ) : ℝ) * (2 * π) := by
      push_cast; field_simp; ring
    rw [this, cos_int_mul_two_pi]
  have hdiff : w (j / 12 ^ m) - w (k / 12 ^ m) = ∑ n ∈ Finset.range (m + 1),
      ((1 / 2 : ℝ) ^ n * cos (12 ^ n * π * (j / 12 ^ m)) -
        (1 / 2 : ℝ) ^ n * cos (12 ^ n * π * (k / 12 ^ m))) := by
    unfold w
    rw [← (summable_w _).tsum_sub (summable_w _)]
    refine tsum_eq_sum fun n hn ↦ ?_
    have hn : m < n := by simpa [Nat.lt_succ_iff] using hn
    rw [hhigh j n hn, hhigh k n hn, sub_self]
  have hlow (n : ℕ) (hn : n ∈ Finset.range m) : -(π * (1 / 2) ^ m * (1 / 6) ^ (m - n)) ≤
      (1 / 2 : ℝ) ^ n * cos (12 ^ n * π * (j / 12 ^ m)) -
        (1 / 2 : ℝ) ^ n * cos (12 ^ n * π * (k / 12 ^ m)) := by
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_lt (Finset.mem_range.1 hn)
    have h1 : cos (12 ^ n * π * (k / 12 ^ (n + l + 1))) -
        cos (12 ^ n * π * (j / 12 ^ (n + l + 1))) ≤
        |(12 : ℝ) ^ n * π * (k / 12 ^ (n + l + 1)) - 12 ^ n * π * (j / 12 ^ (n + l + 1))| :=
      (le_abs_self _).trans (abs_cos_sub_cos_le _ _)
    have h2 : (12 : ℝ) ^ n * π * (k / 12 ^ (n + l + 1)) - 12 ^ n * π * (j / 12 ^ (n + l + 1)) =
        π / 12 ^ (l + 1) * (k - j) := by
      rw [show n + l + 1 = n + (l + 1) by omega, pow_add]; field_simp
    have hp : (0 : ℝ) < π / 12 ^ (l + 1) := div_pos pi_pos (by positivity)
    rw [h2, abs_mul, abs_sub_comm, hjk, mul_one, abs_of_pos hp] at h1
    have h3 : -(π / 12 ^ (l + 1)) ≤ cos (12 ^ n * π * (j / 12 ^ (n + l + 1))) -
        cos (12 ^ n * π * (k / 12 ^ (n + l + 1))) := by linarith
    have h4 : (0 : ℝ) < (1 / 2) ^ n := by positivity
    have h5 : π * (1 / 2) ^ (n + l + 1) * (1 / 6) ^ (n + l + 1 - n) =
        (1 / 2) ^ n * (π / 12 ^ (l + 1)) := by
      rw [show n + l + 1 - n = l + 1 by omega, show n + l + 1 = n + (l + 1) by omega, pow_add,
        show (12 : ℝ) = 2 * 6 by norm_num, mul_pow, one_div_pow, one_div_pow, one_div_pow]
      field_simp
    rw [h5, ← mul_sub, ← mul_neg]
    exact mul_le_mul_of_nonneg_left h3 h4.le
  have hgeo : ∑ n ∈ Finset.range m, (1 / 6 : ℝ) ^ (m - n) ≤ 1 / 5 := by
    have h1 : ∑ n ∈ Finset.range m, (1 / 6 : ℝ) ^ (m - n) =
        ∑ n ∈ Finset.range m, (1 / 6 : ℝ) ^ (n + 1) := by
      rw [← Finset.sum_range_reflect]
      refine Finset.sum_congr rfl fun n hn ↦ ?_
      have := Finset.mem_range.1 hn
      congr 1; omega
    rw [h1]
    clear * -
    have : ∀ m : ℕ, ∑ n ∈ Finset.range m, (1 / 6 : ℝ) ^ (n + 1) = 1 / 5 * (1 - (1 / 6) ^ m) := by
      intro m
      induction m with
      | zero => simp
      | succ m ih => rw [Finset.sum_range_succ, ih]; ring
    rw [this]
    have : (0 : ℝ) < (1 / 6) ^ m := by positivity
    linarith
  have htop (i : ℤ) : (12 : ℝ) ^ m * π * (i / 12 ^ m) = i * π := by field_simp
  have hsum := Finset.sum_le_sum hlow
  rw [Finset.sum_neg_distrib, ← Finset.mul_sum] at hsum
  have hpos : (0 : ℝ) < (1 / 2) ^ m := by positivity
  have h6 : π * (1 / 2) ^ m * ∑ n ∈ Finset.range m, (1 / 6 : ℝ) ^ (m - n) ≤
      π * (1 / 2) ^ m * (1 / 5) := mul_le_mul_of_nonneg_left hgeo (by positivity)
  have h7 : π * (1 / 2) ^ m < 4 * (1 / 2) ^ m := mul_lt_mul_of_pos_right pi_lt_four hpos
  rw [← sub_pos, hdiff, Finset.sum_range_succ, htop, htop, hj, hk]
  linarith

private theorem dips_w : Dips w := by
  intro u v huv
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (show 0 < (v - u) / 4 by linarith)
    (show (1 / 12 : ℝ) < 1 by norm_num)
  have h12 : (0 : ℝ) < 12 ^ m := by positivity
  have hm' : 4 < (v - u) * 12 ^ m := by
    rw [one_div_pow, div_lt_div_iff₀ h12 (by norm_num)] at hm; linarith
  let i : ℤ := ⌈u * 12 ^ m / 2⌉
  have hi1 : u * 12 ^ m / 2 ≤ i := Int.le_ceil _
  have hi2 : (i : ℝ) < u * 12 ^ m / 2 + 1 := Int.ceil_lt_add_one _
  have c0 (i : ℤ) : cos (((2 * i : ℤ) : ℝ) * π) = 1 := by
    rw [show ((2 * i : ℤ) : ℝ) * π = i * (2 * π) by push_cast; ring, cos_int_mul_two_pi]
  have c1 : cos (((2 * i + 1 : ℤ) : ℝ) * π) = -1 := by
    rw [show ((2 * i + 1 : ℤ) : ℝ) * π = π + i * (2 * π) by push_cast; ring,
      cos_add_int_mul_two_pi, cos_pi]
  refine ⟨((2 * i : ℤ) : ℝ) / 12 ^ m, ((2 * i + 1 : ℤ) : ℝ) / 12 ^ m,
    ((2 * (i + 1) : ℤ) : ℝ) / 12 ^ m, ?_, ?_, ?_, ?_,
    w_lt m _ _ (by push_cast; norm_num) (c0 _) c1, w_lt m _ _ (by push_cast; ring_nf; norm_num)
      (c0 _) c1⟩
  · rw [le_div_iff₀ h12]; push_cast; linarith
  · exact div_lt_div_of_pos_right (by push_cast; linarith) h12
  · exact div_lt_div_of_pos_right (by push_cast; linarith) h12
  · rw [div_le_iff₀ h12]; push_cast; linarith

/-- There is a continuous map of the unit interval onto itself which dips in each interval. -/
public theorem exists_dips : ∃ φ : ℝ → ℝ, Continuous φ ∧ Dips φ ∧
    φ '' Icc 0 1 = Icc 0 1 := by
  obtain ⟨p, hp, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 zero_le_one)
    continuous_w.continuousOn
  obtain ⟨q, hq, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 zero_le_one)
    continuous_w.continuousOn
  have hlt : w p < w q := by
    obtain ⟨x, y, z, hx, hxy, hyz, hz, h1, -⟩ := dips_w 0 1 one_pos
    have h2 : w p ≤ w y := hmin ⟨hx.trans hxy.le, hyz.le.trans hz⟩
    have h3 : w x ≤ w q := hmax ⟨hx, (hxy.trans hyz).le.trans hz⟩
    linarith
  have hd : 0 < w q - w p := sub_pos.2 hlt
  refine ⟨fun x ↦ (w x - w p) / (w q - w p), (continuous_w.sub continuous_const).div_const _,
    fun u v huv ↦ ?_, subset_antisymm ?_ ?_⟩
  · obtain ⟨x, y, z, hx, hxy, hyz, hz, h1, h2⟩ := dips_w u v huv
    exact ⟨x, y, z, hx, hxy, hyz, hz, div_lt_div_of_pos_right (by linarith) hd,
      div_lt_div_of_pos_right (by linarith) hd⟩
  · rintro _ ⟨x, hx, rfl⟩
    have h1 : w p ≤ w x := hmin hx
    have h2 : w x ≤ w q := hmax hx
    exact ⟨div_nonneg (by linarith) hd.le, (div_le_one hd).2 (by linarith)⟩
  · intro t ht
    have hsub : uIcc p q ⊆ Icc 0 1 := OrdConnected.uIcc_subset ordConnected_Icc hp hq
    have := intermediate_value_uIcc (f := w) (a := p) (b := q) continuous_w.continuousOn
    obtain ⟨x, hx, hxt⟩ : w p + t * (w q - w p) ∈ w '' uIcc p q := this (by
      rw [uIcc_of_le hlt.le]
      exact ⟨by nlinarith [ht.1], by nlinarith [ht.2]⟩)
    exact ⟨x, hsub hx, by change (w x - w p) / _ = t; rw [hxt]; field_simp; ring⟩

/-- The size of the dips between points with values close to `p` and `q`. -/
private theorem exists_bound {φ : ℝ → ℝ} (hφ : Continuous φ) (hd : Dips φ) {p q : ℝ}
    (hpq : p < q) : ∃ η > 0, ∀ a ∈ Icc (0 : ℝ) 1, ∀ b ∈ Icc (0 : ℝ) 1, |φ a - p| ≤ η →
      |φ b - q| ≤ η → ∃ x y z, x ∈ uIcc a b ∧ z ∈ uIcc a b ∧ x < y ∧ y < z ∧
        φ y < φ x - 2 * η ∧ φ y < φ z - 2 * η := by
  by_contra! h
  choose a ha b hb hap hbq hno using fun n : ℕ ↦ h (1 / ((n : ℝ) + 1)) (by positivity)
  obtain ⟨⟨a', b'⟩, -, ψ, hψ, hlim⟩ := (isCompact_Icc.prod isCompact_Icc).tendsto_subseq
    (x := fun n ↦ (a n, b n)) fun n ↦ mk_mem_prod (ha n) (hb n)
  have hη : Tendsto (fun n ↦ 1 / ((ψ n : ℝ) + 1)) atTop (𝓝 0) :=
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp hψ.tendsto_atTop
  have hla : Tendsto (fun n ↦ a (ψ n)) atTop (𝓝 a') := (continuous_fst.tendsto _).comp hlim
  have hlb : Tendsto (fun n ↦ b (ψ n)) atTop (𝓝 b') := (continuous_snd.tendsto _).comp hlim
  have hval {c : ℕ → ℝ} {c' r : ℝ} (hc : Tendsto (fun n ↦ c (ψ n)) atTop (𝓝 c'))
      (hr : ∀ n, |φ (c n) - r| ≤ 1 / ((n : ℝ) + 1)) : φ c' = r := by
    have h1 : Tendsto (fun n ↦ |φ (c (ψ n)) - r|) atTop (𝓝 |φ c' - r|) :=
      (((hφ.tendsto c').comp hc).sub_const r).abs
    have h2 := le_of_tendsto_of_tendsto' h1 hη fun n ↦ hr (ψ n)
    exact sub_eq_zero.1 (abs_nonpos_iff.1 h2)
  have hne : a' ≠ b' := by
    rintro rfl
    exact hpq.ne ((hval hla hap).symm.trans (hval hlb hbq))
  have hlt : min a' b' < max a' b' := min_lt_max.2 hne
  obtain ⟨u, hu1, hu2⟩ := exists_between hlt
  obtain ⟨v, hv1, hv2⟩ := exists_between hu2
  obtain ⟨x, y, z, hux, hxy, hyz, hzv, h1, h2⟩ := hd u v hv1
  have e1 := (hla.min hlb).eventually (gt_mem_nhds hu1)
  have e2 := (hla.max hlb).eventually (lt_mem_nhds hv2)
  have e3 := hη.eventually (gt_mem_nhds (show 0 < (φ x - φ y) / 2 by linarith))
  have e4 := hη.eventually (gt_mem_nhds (show 0 < (φ z - φ y) / 2 by linarith))
  obtain ⟨n, h3, h4, h5, h6⟩ := (e1.and (e2.and (e3.and e4))).exists
  have := hno (ψ n) x y z ⟨h3.le.trans hux, ((hxy.trans hyz).le.trans hzv).trans h4.le⟩
    ⟨h3.le.trans (hux.trans (hxy.trans hyz).le), hzv.trans h4.le⟩ hxy hyz (by linarith)
  linarith

/-- A function which dips in each interval has no approximate sections over `[p, q]` with
connected level sets. -/
public theorem exists_no_section {φ : ℝ → ℝ} (hφ : Continuous φ) (hd : Dips φ) {p q : ℝ}
    (hpq : p < q) : ∃ η > 0, ∀ {Y : Type} [TopologicalSpace Y] (D : Set Y) (f ρ : Y → ℝ),
      ContinuousOn ρ (D ∩ f ⁻¹' Icc p q) →
      (∀ d ∈ D ∩ f ⁻¹' Icc p q, ρ d ∈ Icc (0 : ℝ) 1 ∧ |φ (ρ d) - f d| ≤ η) →
      (∀ c e, p ≤ c → c ≤ e → e ≤ q → IsPreconnected (D ∩ f ⁻¹' Icc c e)) →
      (∀ t ∈ Icc p q, ∃ d ∈ D, f d = t) → False := by
  obtain ⟨η, hη, H⟩ := exists_bound hφ hd hpq
  refine ⟨η, hη, fun D f ρ hρ hρφ hcon honto ↦ ?_⟩
  obtain ⟨d₁, hd₁, h1⟩ := honto p ⟨le_rfl, hpq.le⟩
  obtain ⟨d₂, hd₂, h2⟩ := honto q ⟨hpq.le, le_rfl⟩
  have m1 : d₁ ∈ D ∩ f ⁻¹' Icc p q := ⟨hd₁, by rw [mem_preimage, h1]; exact ⟨le_rfl, hpq.le⟩⟩
  have m2 : d₂ ∈ D ∩ f ⁻¹' Icc p q := ⟨hd₂, by rw [mem_preimage, h2]; exact ⟨hpq.le, le_rfl⟩⟩
  obtain ⟨x, y, z, hx, hz, hxy, hyz, h3, h4⟩ := H (ρ d₁) (hρφ _ m1).1 (ρ d₂) (hρφ _ m2).1
    (h1 ▸ (hρφ _ m1).2) (h2 ▸ (hρφ _ m2).2)
  have hL : OrdConnected (ρ '' (D ∩ f ⁻¹' Icc p q)) :=
    ((hcon p q le_rfl hpq.le le_rfl).image _ hρ).ordConnected
  have hsub := hL.uIcc_subset ⟨_, m1, rfl⟩ ⟨_, m2, rfl⟩
  obtain ⟨dx, hdx, rfl⟩ := hsub hx
  obtain ⟨dz, hdz, rfl⟩ := hsub hz
  have hmin : p ≤ min (f dx) (f dz) := le_min hdx.2.1 hdz.2.1
  have hmax : max (f dx) (f dz) ≤ q := max_le hdx.2.2 hdz.2.2
  have hL' := ((hcon _ _ hmin min_le_max hmax).image _
    (hρ.mono (inter_subset_inter_right _ (preimage_mono (Icc_subset_Icc hmin hmax))))).ordConnected
  obtain ⟨d, ⟨hdD, hdf⟩, rfl⟩ := hL'.out ⟨dx, ⟨hdx.1, min_le_left _ _, le_max_left _ _⟩, rfl⟩
    ⟨dz, ⟨hdz.1, min_le_right _ _, le_max_right _ _⟩, rfl⟩ ⟨hxy.le, hyz.le⟩
  have h5 := (abs_le.1 (hρφ d ⟨hdD, hmin.trans hdf.1, hdf.2.trans hmax⟩).2).1
  have h6 := (abs_le.1 (hρφ dx hdx).2).2
  have h7 := (abs_le.1 (hρφ dz hdz).2).2
  rcases min_choice (f dx) (f dz) with h | h
  · linarith [h ▸ hdf.1]
  · linarith [h ▸ hdf.1]

end TopologyByExample.OpenProblems.Resolved.NowhereMonotone
