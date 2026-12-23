/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalRows
public import TopologyByExample.Theorems.GridProperties

/-!
# Semiregularity of the rationals with an endpoint for rows

Small intervals of rationals are regular open. A neighbourhood of the endpoint contains small
closed intervals around almost all points of the rows. Their union with the endpoint and zero is
closed, and zero is not in its interior, because the reciprocals of positive integers are omitted.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RationalRows

/-- A sequence of closed sets converging to a point has closed union with this point. -/
private theorem isClosed_insert_iUnion {A : ℕ → Set ℝ} {y : ℝ} (hA : ∀ k, IsClosed (A k))
    (h : ∀ ε > 0, ∀ᶠ k in atTop, A k ⊆ Metric.ball y ε) : IsClosed (insert y (⋃ k, A k)) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  have hxy : 0 < dist x y / 2 := half_pos (dist_pos.mpr fun he ↦ hx (Or.inl he))
  obtain ⟨K, hK⟩ := eventually_atTop.mp (h _ hxy)
  have hn : ∀ k ∈ Iio K, (A k)ᶜ ∈ 𝓝 x := fun k _ ↦
    (hA k).isOpen_compl.mem_nhds fun hk ↦ hx (Or.inr (mem_iUnion.mpr ⟨k, hk⟩))
  filter_upwards [(biInter_mem (finite_Iio K)).mpr hn, Metric.ball_mem_nhds x hxy]
    with z hz hzx hzA
  have hfar : z ∉ Metric.ball y (dist x y / 2) := fun hzy ↦ by
    have := dist_triangle_left x y z
    rw [Metric.mem_ball] at hzx hzy
    linarith
  rcases hzA with rfl | hzA
  · exact hfar (Metric.mem_ball_self hxy)
  · obtain ⟨k, hk⟩ := mem_iUnion.mp hzA
    rcases lt_or_ge k K with hkK | hkK
    · exact mem_iInter₂.mp hz k hkK hk
    · exact hfar (hK k hkK hk)

/-- Rational points have small regular open neighbourhoods. -/
private theorem exists_regular_rat {U : Set RationalRows} (hU : IsOpen U) {q : ℚ}
    (hq : rat q ∈ U) : ∃ V : Set RationalRows, interior (closure V) = V ∧ rat q ∈ V ∧ V ⊆ U := by
  obtain ⟨n, hn⟩ : ∃ n, (q : ℝ) ≠ limit n := ⟨0, fun h ↦ irrational_limit 0 ⟨q, h⟩⟩
  obtain ⟨δ, hδ, hs⟩ := Metric.isOpen_iff.mp hU.1 q hq
  obtain ⟨r, hr0, hr⟩ := exists_rat_btwn (lt_min hδ (abs_pos.mpr (sub_ne_zero.mpr hn)))
  have hr0 : 0 < r := by exact_mod_cast hr0
  have hIcc : IsClosed (insert endpoint (rat '' Icc (q - r) (q + r))) := by
    refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, fun h ↦ absurd (Or.inl rfl) h⟩)
    have : rat ⁻¹' (insert endpoint (rat '' Icc (q - r) (q + r)))ᶜ = (Icc (q - r) (q + r))ᶜ := by
      ext x
      simp [rat_injective.eq_iff]
    rw [this]
    exact isClosed_Icc.isOpen_compl
  have hopen : IsOpen (rat '' Ioo (q - r) (q + r)) := isOpenEmbedding_rat.isOpenMap _ isOpen_Ioo
  have hcl : closure (rat '' Ioo (q - r) (q + r)) ⊆ insert endpoint (rat '' Icc (q - r) (q + r)) :=
    closure_minimal ((image_mono Ioo_subset_Icc_self).trans (subset_insert _ _)) hIcc
  refine ⟨rat '' Ioo (q - r) (q + r), Subset.antisymm (fun x hx ↦ ?_)
    (interior_maximal subset_closure hopen), ⟨q, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
  · have hsub := interior_subset.trans hcl
    cases x with
    | endpoint =>
      have hm : limit n ∈ Icc ((q : ℝ) - r) (q + r) := by
        refine isClosed_Icc.mem_of_tendsto (tendsto_row n)
          (((isOpen_iff.mp isOpen_interior).2 hx n).mono fun k hk ↦ ?_)
        obtain h | ⟨p, hp, h⟩ := hsub hk
        · exact absurd h nofun
        · obtain rfl := rat.inj h
          exact ⟨by exact_mod_cast hp.1, by exact_mod_cast hp.2⟩
      have : |(q : ℝ) - limit n| ≤ r := abs_le.mpr ⟨by linarith [hm.2], by linarith [hm.1]⟩
      exact absurd (hr.trans_le (min_le_right _ _)) this.not_gt
    | rat p =>
      refine ⟨p, ?_, rfl⟩
      rw [← interior_Icc]
      refine interior_maximal (fun y hy ↦ ?_) (isOpen_iff.mp isOpen_interior).1 hx
      obtain h | ⟨z, hz, h⟩ := hsub hy
      · exact absurd h nofun
      · exact rat.inj h ▸ hz
  · rintro _ ⟨x, hx, rfl⟩
    refine hs ?_
    rw [Metric.mem_ball, Rat.dist_eq]
    have h1 : (q : ℝ) - r < x := by exact_mod_cast hx.1
    have h2 : (x : ℝ) < q + r := by exact_mod_cast hx.2
    exact (abs_lt.mpr ⟨by linarith, by linarith⟩).trans (hr.trans_le (min_le_left _ _))

/-- No reciprocal of a positive integer lies strictly between two consecutive ones. -/
private theorem reciprocal_notMem (m n : ℕ) :
    (1 / (m + 1) : ℝ) ∉ Ioo (1 / (n + 2) : ℝ) (1 / (n + 1)) := by
  rintro ⟨h1, h2⟩
  have h1 := (one_div_lt_one_div (by positivity) (by positivity)).mp h1
  have h2 := (one_div_lt_one_div (by positivity) (by positivity)).mp h2
  have h1 : m < n + 1 := by exact_mod_cast (by linarith : (m : ℝ) < n + 1)
  have h2 : n < m := by exact_mod_cast (by linarith : (n : ℝ) < m)
  omega

/-- Around each point of a row take a small closed interval inside a given open set. -/
private theorem exists_radius {U : Set RationalRows} (hU : IsOpen U) (n k : ℕ) :
    ∃ r > 0, r ≤ 1 / ((k : ℝ) + 1) ∧
      Metric.closedBall (row n k : ℝ) r ⊆ Ioo (1 / (n + 2) : ℝ) (1 / (n + 1)) ∧
      (rat (row n k) ∈ U → ∀ p : ℚ, (p : ℝ) ∈ Metric.closedBall (row n k : ℝ) r → rat p ∈ U) := by
  obtain ⟨a, ha, has⟩ := Metric.isOpen_iff.mp isOpen_Ioo (row n k : ℝ)
    (show _ ∈ Ioo (1 / (n + 2) : ℝ) (1 / (n + 1)) from
      ⟨lt_row n k, (row_lt n k).trans (limit_lt n)⟩)
  obtain ⟨b, hb, hbs⟩ : ∃ b > 0, rat (row n k) ∈ U → ∀ p : ℚ,
      (p : ℝ) ∈ Metric.ball (row n k : ℝ) b → rat p ∈ U := by
    by_cases h : rat (row n k) ∈ U
    · obtain ⟨b, hb, hbs⟩ := Metric.isOpen_iff.mp hU.1 _ h
      exact ⟨b, hb, fun _ p hp ↦ hbs (by simpa [Rat.dist_eq, Real.dist_eq] using hp)⟩
    · exact ⟨1, one_pos, fun h' ↦ absurd h' h⟩
  have hk : (0 : ℝ) < 1 / (k + 1) := by positivity
  have hr : 0 < min (min a b) (1 / ((k : ℝ) + 1)) := lt_min (lt_min ha hb) hk
  refine ⟨_, half_pos hr, (half_le_self hr.le).trans (min_le_right _ _), ?_, fun h p hp ↦ ?_⟩
  · exact (Metric.closedBall_subset_ball ((half_lt_self hr).trans_le
      ((min_le_left _ _).trans (min_le_left _ _)))).trans has
  · exact hbs h p (Metric.closedBall_subset_ball ((half_lt_self hr).trans_le
      ((min_le_left _ _).trans (min_le_right _ _))) hp)

/-- The endpoint has small regular open neighbourhoods. -/
private theorem exists_regular_endpoint {U : Set RationalRows} (hU : IsOpen U)
    (he : endpoint ∈ U) :
    ∃ V : Set RationalRows, interior (closure V) = V ∧ endpoint ∈ V ∧ V ⊆ U := by
  choose r hr hrk hrI hrU using exists_radius hU
  let A (n k : ℕ) : Set ℝ := {x | rat (row n k) ∈ U ∧ x ∈ Metric.closedBall (row n k : ℝ) (r n k)}
  have hA (n k) : IsClosed (A n k) := by
    by_cases h : rat (row n k) ∈ U
    · have : A n k = Metric.closedBall (row n k : ℝ) (r n k) := by
        ext x
        simp [A, h]
      exact this ▸ Metric.isClosed_closedBall
    · simp [A, h]
  let Z (n : ℕ) : Set ℝ := insert (limit n) (⋃ k, A n k)
  have hZ (n) : IsClosed (Z n) := by
    refine isClosed_insert_iUnion (hA n) fun ε hε ↦ ?_
    have h1 := (tendsto_row n).eventually (Metric.ball_mem_nhds _ (half_pos hε))
    have h2 := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds (half_pos hε))
    filter_upwards [h1, h2] with k h1 h2 x ⟨_, hx⟩
    rw [Metric.mem_ball]
    rw [Metric.mem_closedBall] at hx
    linarith [dist_triangle x (row n k : ℝ) (limit n), hrk n k]
  have hZI (n) : Z n ⊆ Ioo (1 / (n + 2) : ℝ) (1 / (n + 1)) := by
    refine insert_subset ⟨lt_limit n, limit_lt n⟩ (iUnion_subset fun k x hx ↦ hrI n k hx.2)
  have hT : IsClosed (insert 0 (⋃ n, Z n)) := by
    refine isClosed_insert_iUnion hZ fun ε hε ↦ ?_
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds hε)] with n hn x hx
    have hx := hZI n hx
    rw [Metric.mem_ball, Real.dist_eq, sub_zero,
      abs_of_pos ((by positivity : (0 : ℝ) < 1 / (n + 2)).trans hx.1)]
    exact hx.2.trans hn
  let E : Set RationalRows := insert endpoint (rat '' (Rat.cast ⁻¹' insert 0 (⋃ n, Z n)))
  have hE : IsClosed E := by
    refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, fun h ↦ absurd (Or.inl rfl) h⟩)
    have : rat ⁻¹' Eᶜ = Rat.cast ⁻¹' (insert 0 (⋃ n, Z n))ᶜ := by
      ext x
      simp [E, rat_injective.eq_iff]
    rw [this]
    exact hT.isOpen_compl.preimage Rat.continuous_coe_real
  let V : Set RationalRows := insert endpoint (rat '' {p | ∃ n k, rat (row n k) ∈ U ∧
    (p : ℝ) ∈ Metric.ball (row n k : ℝ) (r n k)})
  have hV : IsOpen V := by
    refine isOpen_iff.mpr ⟨?_, fun _ n ↦ (hU.2 he n).mono fun k hk ↦
      Or.inr ⟨_, ⟨n, k, hk, Metric.mem_ball_self (hr n k)⟩, rfl⟩⟩
    have : rat ⁻¹' V = ⋃ n, ⋃ k, ⋃ _ : rat (row n k) ∈ U,
        Rat.cast ⁻¹' Metric.ball (row n k : ℝ) (r n k) := by
      ext x
      simp [V, rat_injective.eq_iff]
    rw [this]
    exact isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
      Metric.isOpen_ball.preimage Rat.continuous_coe_real
  have hVE : closure V ⊆ E := by
    refine closure_minimal (insert_subset_insert (image_mono ?_)) hE
    rintro p ⟨n, k, hk, hp⟩
    exact Or.inr (mem_iUnion.mpr ⟨n, Or.inr (mem_iUnion.mpr
      ⟨k, hk, Metric.ball_subset_closedBall hp⟩)⟩)
  refine ⟨interior (closure V), ?_, interior_maximal subset_closure hV (Or.inl rfl),
    fun x hx ↦ ?_⟩
  · refine Subset.antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  obtain rfl | ⟨p, hp, rfl⟩ := hVE (interior_subset hx)
  · exact he
  rcases hp with hp | hp
  · obtain rfl : p = 0 := by exact_mod_cast hp
    obtain ⟨δ, hδ, hs⟩ := Metric.isOpen_iff.mp
      (isOpen_iff.mp (isOpen_interior (s := closure V))).1 0 hx
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
    have hpos : (0 : ℝ) < 1 / (m + 1) := by positivity
    have hmem : (1 / (m + 1) : ℚ) ∈ rat ⁻¹' interior (closure V) := hs <| by
      rw [Metric.mem_ball, Rat.dist_eq]
      push_cast
      rwa [sub_zero, abs_of_pos hpos]
    obtain h | ⟨y, hy, h⟩ := hVE (interior_subset hmem)
    · exact absurd h nofun
    obtain rfl := rat.inj h
    rcases hy with hy | hy
    · push_cast at hy
      exact absurd hy hpos.ne'
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      have := hZI n hn
      push_cast at this
      exact absurd this (reciprocal_notMem m n)
  · obtain ⟨n, hn | hn⟩ := mem_iUnion.mp hp
    · exact absurd ⟨p, hn⟩ (irrational_limit n)
    · obtain ⟨k, hk, hp⟩ := mem_iUnion.mp hn
      exact hrU n k hk p hp

/-- The regular open sets form a base. -/
theorem semiregularSpace : SemiregularSpace RationalRows := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun x U hx hU ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  cases x with
  | rat q => exact exists_regular_rat hU hx
  | endpoint => exact exists_regular_endpoint hU hx

end TopologyByExample.RationalRows
