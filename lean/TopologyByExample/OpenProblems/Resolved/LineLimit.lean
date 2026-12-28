/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Sigmoid
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Embeddings in the line as limits

Let `h` be a real function on a space `X`. We say that `h` separates the point `x` from the
complement of `W` if `W` contains the preimage of some neighbourhood of `h x`. The function is
*good* if at every point `x` either the value `h x` is isolated in the range of `h`, or `h`
separates `x` from the complement of each neighbourhood of `x`.

If there is a sequence of good continuous functions `h n` such that for every neighbourhood `W` of a
point `x` some `h n` separates `x` from the complement of `W`, then `X` embeds in the line
(`exists_isEmbedding_real`). The embedding is the uniform limit of functions `F n`, where
`F (n + 1)` is `F n + c * room (F n) * h n`; here `room F x` is the distance from `F x` to the other
values of `F` (at most `1`), and `c` is a small constant. So `F (n + 1)` refines `F n` like a
lexicographic order.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RimCompactLine

variable {X : Type*}

/-- The function `h` separates `x` from the complement of `W`. -/
def Sep (h : X → ℝ) (x : X) (W : Set X) : Prop := ∃ η > 0, ∀ y, |h y - h x| < η → y ∈ W

/-- The value of `h` at `x` is isolated in the range of `h`. -/
def Isolated (h : X → ℝ) (x : X) : Prop := Sep h x {y | h y = h x}

/-- Every value of `h` is isolated in the range, unless `h` separates the point from the
complements of all its neighbourhoods. -/
def Good [TopologicalSpace X] (h : X → ℝ) : Prop :=
  ∀ x, Isolated h x ∨ ∀ W ∈ 𝓝 x, Sep h x W

theorem Sep.mono {h : X → ℝ} {x : X} {W W' : Set X} (H : Sep h x W) (hW : W ⊆ W') :
    Sep h x W' :=
  let ⟨η, hη, h1⟩ := H
  ⟨η, hη, fun y hy ↦ hW (h1 y hy)⟩

theorem sep_iff {h : X → ℝ} {x : X} {W : Set X} :
    Sep h x W ↔ ∃ V ∈ 𝓝 (h x), h ⁻¹' V ⊆ W := by
  constructor
  · rintro ⟨η, hη, H⟩
    exact ⟨Metric.ball (h x) η, Metric.ball_mem_nhds _ hη, fun y hy ↦ H y (by
      rwa [← Real.dist_eq])⟩
  · rintro ⟨V, hV, H⟩
    obtain ⟨η, hη, h1⟩ := Metric.mem_nhds_iff.1 hV
    exact ⟨η, hη, fun y hy ↦ H (h1 (by rwa [Metric.mem_ball, Real.dist_eq]))⟩

/-- Separation does not change if the function is composed with an embedding of the line. -/
theorem Sep.comp {h : X → ℝ} {x : X} {W : Set X} (H : Sep h x W) {σ : ℝ → ℝ} (hσ : IsInducing σ) :
    Sep (σ ∘ h) x W := by
  obtain ⟨V, hV, hW⟩ := sep_iff.1 H
  rw [hσ.nhds_eq_comap] at hV
  obtain ⟨V', hV', h1⟩ := hV
  exact sep_iff.2 ⟨V', hV', fun y hy ↦ hW (h1 hy)⟩

theorem Good.comp [TopologicalSpace X] {h : X → ℝ} (H : Good h) {σ : ℝ → ℝ} (hσ : IsEmbedding σ) :
    Good (σ ∘ h) := fun x ↦ (H x).imp
  (fun h1 ↦ (Sep.comp h1 hσ.isInducing).mono fun _ hy ↦ congrArg σ hy)
  fun h1 W hW ↦ (h1 W hW).comp hσ.isInducing

/-! ### Refining a function -/

/-- The distance of `F x` from the other values of `F`, if this is at most `1`. -/
noncomputable def room (F : X → ℝ) (x : X) : ℝ :=
  sInf (insert 1 {r | ∃ y, F y ≠ F x ∧ r = |F y - F x|})

theorem le_room {F : X → ℝ} {x : X} {η : ℝ} (h1 : η ≤ 1)
    (h : ∀ y, F y ≠ F x → η ≤ |F y - F x|) : η ≤ room F x := by
  refine le_csInf (insert_nonempty _ _) ?_
  rintro r (rfl | ⟨y, hy, rfl⟩)
  · exact h1
  · exact h y hy

theorem room_nonneg (F : X → ℝ) (x : X) : 0 ≤ room F x :=
  le_room zero_le_one fun _ _ ↦ abs_nonneg _

theorem bddBelow_room (F : X → ℝ) (x : X) :
    BddBelow (insert 1 {r | ∃ y, F y ≠ F x ∧ r = |F y - F x|}) := by
  refine ⟨0, ?_⟩
  rintro r (rfl | ⟨y, -, rfl⟩)
  · exact zero_le_one
  · exact abs_nonneg _

theorem room_le_one (F : X → ℝ) (x : X) : room F x ≤ 1 :=
  csInf_le (bddBelow_room F x) (mem_insert _ _)

theorem room_le {F : X → ℝ} {x y : X} (h : F y ≠ F x) : room F x ≤ |F y - F x| :=
  csInf_le (bddBelow_room F x) (mem_insert_of_mem _ ⟨y, h, rfl⟩)

theorem room_congr {F : X → ℝ} {x y : X} (h : F y = F x) : room F y = room F x := by
  simp only [room, h]

theorem room_pos_iff {F : X → ℝ} {x : X} : 0 < room F x ↔ Isolated F x := by
  constructor
  · intro h
    exact ⟨_, h, fun y hy ↦ by_contra fun h1 ↦ absurd hy (not_lt.2 (room_le h1))⟩
  · rintro ⟨η, hη, h⟩
    refine lt_of_lt_of_le (lt_min zero_lt_one hη) (le_room (min_le_left _ _) fun y hy ↦ ?_)
    by_contra h1
    exact hy (h y ((not_le.1 h1).trans_le (min_le_right _ _)))

/-- The refinement of `F` by `h`. -/
noncomputable def step (c : ℝ) (F h : X → ℝ) (x : X) : ℝ := F x + c * room F x * h x

section

variable {c : ℝ} {F h : X → ℝ}

theorem abs_step_sub_le (hc0 : 0 ≤ c) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) (x : X) :
    |step c F h x - F x| ≤ c := by
  have h1 : step c F h x - F x = c * (room F x * h x) := by
    rw [step]
    ring
  have h2 : 0 ≤ room F x * h x := mul_nonneg (room_nonneg F x) (h01 x).1
  rw [h1, abs_of_nonneg (mul_nonneg hc0 h2)]
  exact mul_le_of_le_one_right hc0
    ((mul_le_of_le_one_right (room_nonneg F x) (h01 x).2).trans (room_le_one F x))

theorem step_gap_of_lt (hc0 : 0 ≤ c) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) {x y : X} (hxy : F x < F y) :
    (1 - c) * (F y - F x) ≤ step c F h y - step c F h x := by
  have h1 : room F x ≤ F y - F x := by
    have := room_le (F := F) hxy.ne'
    rwa [abs_of_pos (sub_pos.2 hxy)] at this
  have h2 : room F x * h x ≤ F y - F x :=
    (mul_le_of_le_one_right (room_nonneg F x) (h01 x).2).trans h1
  have h3 : 0 ≤ c * (room F y * h y) :=
    mul_nonneg hc0 (mul_nonneg (room_nonneg F y) (h01 y).1)
  have h4 := mul_le_mul_of_nonneg_left h2 hc0
  simp only [step]
  nlinarith

/-- The refinement keeps the distances between different values up to a factor. -/
theorem step_gap (hc0 : 0 ≤ c) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) (x y : X) :
    (1 - c) * |F y - F x| ≤ |step c F h y - step c F h x| := by
  rcases lt_trichotomy (F x) (F y) with h1 | h1 | h1
  · rw [abs_of_pos (sub_pos.2 h1)]
    exact (step_gap_of_lt hc0 h01 h1).trans (le_abs_self _)
  · rw [h1, sub_self, abs_zero, mul_zero]
    exact abs_nonneg _
  · rw [abs_sub_comm (F y), abs_of_pos (sub_pos.2 h1), abs_sub_comm (step c F h y)]
    exact (step_gap_of_lt hc0 h01 h1).trans (le_abs_self _)

theorem Sep.step (hc0 : 0 ≤ c) (hc1 : c < 1) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) {x : X} {W : Set X}
    (H : Sep F x W) : Sep (step c F h) x W := by
  obtain ⟨η, hη, H⟩ := H
  refine ⟨(1 - c) * η, mul_pos (sub_pos.2 hc1) hη, fun y hy ↦ H y ?_⟩
  exact lt_of_mul_lt_mul_left ((step_gap hc0 h01 x y).trans_lt hy) (sub_pos.2 hc1).le

/-- At an isolated value of `F`, the refinement separates as well as `h`. -/
theorem Isolated.sep_step (hc0 : 0 < c) (hc1 : c < 1) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) {x : X}
    {W : Set X} (hF : Isolated F x) (H : Sep h x W) :
    Sep (RimCompactLine.step c F h) x ({y | F y = F x} ∩ W) := by
  obtain ⟨η, hη, H⟩ := H
  have hr := room_pos_iff.2 hF
  refine ⟨min ((1 - c) * room F x) (c * room F x * η),
    lt_min (mul_pos (sub_pos.2 hc1) hr) (mul_pos (mul_pos hc0 hr) hη), fun y hy ↦ ?_⟩
  have h1 : F y = F x := by
    by_contra hne
    have h2 := (step_gap hc0.le h01 x y).trans_lt (hy.trans_le (min_le_left _ _))
    exact absurd (lt_of_mul_lt_mul_left h2 (sub_pos.2 hc1).le) (not_lt.2 (room_le hne))
  refine ⟨h1, H y ?_⟩
  have h2 : RimCompactLine.step c F h y - RimCompactLine.step c F h x =
      c * room F x * (h y - h x) := by
    simp only [RimCompactLine.step, h1, room_congr h1]
    ring
  have h3 := hy.trans_le (min_le_right _ _)
  rw [h2, abs_mul, abs_of_pos (mul_pos hc0 hr)] at h3
  exact lt_of_mul_lt_mul_left h3 (mul_pos hc0 hr).le

variable [TopologicalSpace X]

theorem Good.step (hc0 : 0 < c) (hc1 : c < 1) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) (hF : Good F)
    (hh : Good h) : Good (step c F h) := by
  intro x
  rcases hF x with h1 | h1
  · refine (hh x).imp (fun h2 ↦ (h1.sep_step hc0 hc1 h01 h2).mono ?_) fun h2 W hW ↦
      (h1.sep_step hc0 hc1 h01 (h2 W hW)).mono inter_subset_right
    rintro y ⟨h3, h4⟩
    simp only [mem_ofPred_eq] at h3 h4 ⊢
    simp only [RimCompactLine.step, h3, h4, room_congr h3]
  · exact Or.inr fun W hW ↦ (h1 W hW).step hc0.le hc1 h01

theorem Good.sep_step (hc0 : 0 < c) (hc1 : c < 1) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) (hF : Good F)
    {x : X} {W : Set X} (hW : W ∈ 𝓝 x) (H : Sep h x W) : Sep (RimCompactLine.step c F h) x W := by
  rcases hF x with h1 | h1
  · exact (h1.sep_step hc0 hc1 h01 H).mono inter_subset_right
  · exact (h1 W hW).step hc0.le hc1 h01

theorem continuous_step (hc0 : 0 ≤ c) (h01 : ∀ x, h x ∈ Icc (0 : ℝ) 1) (hF : Continuous F)
    (hh : Continuous h) : Continuous (step c F h) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  rcases (room_nonneg F x).eq_or_lt with h0 | h0
  · have hroom (y : X) : room F y ≤ |F y - F x| := by
      by_cases h1 : F y = F x
      · rw [room_congr h1, ← h0]
        exact abs_nonneg _
      · rw [abs_sub_comm]
        exact room_le (Ne.symm h1)
    have hx : step c F h x = F x := by simp [step, ← h0]
    have h2 : Tendsto (fun y ↦ F y + c * |F y - F x|) (𝓝 x) (𝓝 (F x)) := by
      have h3 : Continuous fun y ↦ F y + c * |F y - F x| := by fun_prop
      simpa using h3.tendsto x
    rw [ContinuousAt, hx]
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le (hF.tendsto x) h2 (fun y ↦ ?_) fun y ↦ ?_
    · exact le_add_of_nonneg_right (mul_nonneg (mul_nonneg hc0 (room_nonneg F y)) (h01 y).1)
    · change F y + c * room F y * h y ≤ _
      rw [mul_assoc]
      gcongr
      exact (mul_le_of_le_one_right (room_nonneg F y) (h01 y).2).trans (hroom y)
  · obtain ⟨η, hη, H⟩ := room_pos_iff.1 h0
    have h1 : ∀ᶠ y in 𝓝 x, step c F h y = F x + c * room F x * h y := by
      have h2 : ∀ᶠ y in 𝓝 x, |F y - F x| < η :=
        (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simpa using hη)
      filter_upwards [h2] with y hy
      have h3 : F y = F x := H y hy
      rw [step, h3, room_congr h3]
    exact ((continuous_const.add (continuous_const.mul hh)).continuousAt).congr
      (h1.mono fun y hy ↦ hy.symm)

end

/-! ### The limit -/

/-- The sequence of refinements. -/
noncomputable def approx (h : ℕ → X → ℝ) : ℕ → X → ℝ
  | 0 => fun _ ↦ 0
  | n + 1 => step ((1 / 2) ^ (n + 2)) (approx h n) (h n)

section

variable {h : ℕ → X → ℝ} (h01 : ∀ n x, h n x ∈ Icc (0 : ℝ) 1)

theorem half_pow_pos (n : ℕ) : (0 : ℝ) < (1 / 2) ^ (n + 2) := by positivity

theorem half_pow_lt (n : ℕ) : ((1 : ℝ) / 2) ^ (n + 2) < 1 :=
  pow_lt_one₀ (by norm_num) (by norm_num) (by lia)

include h01

theorem approx_gap (n m : ℕ) (hnm : n ≤ m) (x y : X) :
    (1 / 2 + (1 / 2) ^ (m + 1)) * |approx h n y - approx h n x| ≤
      |approx h m y - approx h m x| := by
  induction m, hnm using Nat.le_induction with
  | base =>
    refine mul_le_of_le_one_left (abs_nonneg _) ?_
    have h1 : ((1 : ℝ) / 2) ^ (n + 1) ≤ (1 / 2) ^ 1 :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (by lia)
    norm_num at h1 ⊢
    linarith
  | succ m _ ih =>
    refine le_trans ?_ (step_gap (half_pow_pos m).le (h01 m) x y)
    have h1 : ((1 : ℝ) / 2) ^ (m + 1) ≤ (1 / 2) ^ 1 :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (by lia)
    have h2 : ((1 : ℝ) / 2) ^ (m + 2) = (1 / 2) ^ (m + 1) / 2 := by ring
    have h3 : (0 : ℝ) < (1 / 2) ^ (m + 1) := by positivity
    have h4 : (1 : ℝ) / 2 + (1 / 2) ^ (m + 1 + 1) ≤
        (1 - (1 / 2) ^ (m + 2)) * (1 / 2 + (1 / 2) ^ (m + 1)) := by
      rw [show m + 1 + 1 = m + 2 from rfl, h2]
      nlinarith
    calc _ ≤ (1 - (1 / 2) ^ (m + 2)) * (1 / 2 + (1 / 2) ^ (m + 1)) *
          |approx h n y - approx h n x| := mul_le_mul_of_nonneg_right h4 (abs_nonneg _)
      _ = (1 - (1 / 2) ^ (m + 2)) *
          ((1 / 2 + (1 / 2) ^ (m + 1)) * |approx h n y - approx h n x|) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left ih (sub_pos.2 (half_pow_lt m)).le

theorem dist_approx_succ (n : ℕ) (x : X) :
    dist (approx h n x) (approx h (n + 1) x) ≤ 1 / 4 * (1 / 2) ^ n := by
  rw [dist_comm, Real.dist_eq]
  refine (abs_step_sub_le (half_pow_pos n).le (h01 n) x).trans (le_of_eq ?_)
  ring

theorem exists_limit : ∃ G : X → ℝ,
    (∀ x, Tendsto (fun n ↦ approx h n x) atTop (𝓝 (G x))) ∧
      TendstoUniformly (approx h) G atTop := by
  have h1 (x : X) := cauchySeq_of_le_geometric (1 / 2) (1 / 4) (by norm_num)
    fun n ↦ dist_approx_succ h01 n x
  choose G hG using fun x ↦ cauchySeq_tendsto_of_complete (h1 x)
  refine ⟨G, hG, Metric.tendstoUniformly_iff.2 fun ε hε ↦ ?_⟩
  have h2 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / 4 * (1 / 2) ^ n / (1 - 1 / 2)) atTop (𝓝 0) := by
    have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 : ℝ) / 2) (by norm_num)
      (by norm_num)).const_mul (1 / 4)).div_const (1 - 1 / 2)
    simpa using this
  filter_upwards [h2.eventually (gt_mem_nhds hε)] with n hn x
  rw [dist_comm]
  exact (dist_le_of_le_geometric_of_tendsto (1 / 2) (1 / 4) (by norm_num)
    (fun n ↦ dist_approx_succ h01 n x) (hG x) n).trans_lt hn

variable [TopologicalSpace X]

theorem good_approx (hg : ∀ n, Good (h n)) (n : ℕ) : Good (approx h n) := by
  induction n with
  | zero => exact fun x ↦ Or.inl ⟨1, one_pos, fun _ _ ↦ rfl⟩
  | succ n ih => exact ih.step (half_pow_pos n) (half_pow_lt n) (h01 n) (hg n)

theorem continuous_approx (hc : ∀ n, Continuous (h n)) (n : ℕ) : Continuous (approx h n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih => exact continuous_step (half_pow_pos n).le (h01 n) ih (hc n)

/-- A space with a separating sequence of good functions with values in `[0, 1]` embeds in the
line. -/
theorem exists_isEmbedding_of_mem_Icc [T0Space X] (hc : ∀ n, Continuous (h n))
    (hg : ∀ n, Good (h n)) (hs : ∀ x, ∀ W ∈ 𝓝 x, ∃ n, Sep (h n) x W) :
    ∃ G : X → ℝ, IsEmbedding G := by
  obtain ⟨G, hG, hunif⟩ := exists_limit h01
  have hGc : Continuous G := hunif.continuous (Frequently.of_forall (continuous_approx h01 hc))
  have hsep (x : X) (W : Set X) (hW : W ∈ 𝓝 x) : Sep G x W := by
    obtain ⟨n, hn⟩ := hs x W hW
    obtain ⟨η, hη, H⟩ := (good_approx h01 hg n).sep_step (half_pow_pos n) (half_pow_lt n) (h01 n)
      hW hn
    refine ⟨1 / 2 * η, by positivity, fun y hy ↦ H y ?_⟩
    have h1 : 1 / 2 * |approx h (n + 1) y - approx h (n + 1) x| ≤ |G y - G x| := by
      refine ge_of_tendsto ((hG y).sub (hG x)).abs (eventually_atTop.2 ⟨n + 1, fun m hm ↦ ?_⟩)
      refine le_trans ?_ (approx_gap h01 (n + 1) m hm x y)
      gcongr
      exact le_add_of_nonneg_right (by positivity)
    exact lt_of_mul_lt_mul_left (h1.trans_lt hy) (by norm_num)
  refine ⟨G, IsInducing.isEmbedding (isInducing_iff_nhds.2 fun x ↦ ?_)⟩
  refine le_antisymm (hGc.tendsto x).le_comap fun W hW ↦ ?_
  obtain ⟨V, hV, h1⟩ := sep_iff.1 (hsep x W hW)
  exact ⟨V, hV, h1⟩

end

/-- A space with a countable separating family of good functions embeds in the line. -/
theorem exists_isEmbedding_real [TopologicalSpace X] [T0Space X] {H : Set (X → ℝ)}
    (hH : H.Countable) (hc : ∀ h ∈ H, Continuous h) (hg : ∀ h ∈ H, Good h)
    (hs : ∀ x, ∀ W ∈ 𝓝 x, ∃ h ∈ H, Sep h x W) : ∃ G : X → ℝ, IsEmbedding G := by
  rcases H.eq_empty_or_nonempty with rfl | hne
  · have : IsEmpty X := ⟨fun x ↦ by simpa using hs x univ univ_mem⟩
    exact ⟨fun _ ↦ 0, .of_subsingleton _⟩
  obtain ⟨h, rfl⟩ := hH.exists_eq_range hne
  have hσ : IsEmbedding Real.sigmoid :=
    IsEmbedding.subtypeVal.comp isEmbedding_sigmoid
  refine exists_isEmbedding_of_mem_Icc (h := fun n ↦ Real.sigmoid ∘ h n)
    (fun n x ↦ ⟨(Real.sigmoid_pos _).le, (Real.sigmoid_lt_one _).le⟩)
    (fun n ↦ hσ.continuous.comp (hc _ (mem_range_self n)))
    (fun n ↦ (hg _ (mem_range_self n)).comp hσ) fun x W hW ↦ ?_
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hs x W hW
  exact ⟨n, hn.comp hσ.isInducing⟩

end TopologyByExample.OpenProblems.Resolved.RimCompactLine
