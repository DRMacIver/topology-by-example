/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LimitComb
public import TopologyByExample.OpenProblems.Resolved.StarFrames
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
public import TopologyByExample.OpenProblems.Resolved.OpenChoices
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# The first point map of a comb

We consider the comb with teeth at `0` and at the numbers `2⁻¹, 2⁻², …`. The first point of a
subcontinuum has the largest first coordinate and the smallest second coordinate which occur in the
subcontinuum. The feet of the teeth at the numbers `2⁻ⁿ` have star neighbourhoods with three legs,
and these form a null family.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.LimitComb

open OpenProblems StarFrames ContinuumSizes

/-- The places of the teeth. -/
@[expose] noncomputable def pos (n : ℕ) : ℝ := (1 / 2) ^ (n + 1)

/-- The set of all places of teeth. -/
@[expose] noncomputable def teeth : Set ℝ := insert 0 (range pos)

theorem pos_pos (n : ℕ) : 0 < pos n := by
  unfold pos
  positivity

theorem pos_le_half (n : ℕ) : pos n ≤ 1 / 2 := by
  unfold pos
  exact pow_le_of_le_one (by norm_num) (by norm_num) n.succ_ne_zero

theorem pos_le_of_lt {m n : ℕ} (h : m < n) : pos n ≤ pos m / 2 := by
  have h1 : pos m / 2 = (1 / 2) ^ (m + 2) := by
    unfold pos
    ring
  rw [h1]
  unfold pos
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by lia)

theorem tendsto_pos : Tendsto pos atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp (tendsto_add_atTop_nat 1)

theorem isClosed_teeth : IsClosed teeth := tendsto_pos.isCompact_insert_range.isClosed

theorem countable_teeth : teeth.Countable := (countable_range pos).insert 0

theorem teeth_subset : teeth ⊆ Icc 0 1 := by
  rintro _ (rfl | ⟨n, rfl⟩)
  · exact ⟨le_rfl, zero_le_one⟩
  · exact ⟨(pos_pos n).le, (pos_le_half n).trans (by norm_num)⟩

theorem pos_mem (n : ℕ) : pos n ∈ teeth := .inr ⟨n, rfl⟩

theorem zero_mem : (0 : ℝ) ∈ teeth := .inl rfl

/-- The distance from a tooth to the other teeth. -/
theorem half_le_abs {n : ℕ} {t : ℝ} (ht : t ∈ teeth) (h : t ≠ pos n) :
    pos n / 2 ≤ |t - pos n| := by
  have h0 := pos_pos n
  obtain rfl | ⟨m, rfl⟩ := ht
  · rw [zero_sub, abs_neg, abs_of_pos h0]
    linarith
  · rcases lt_trichotomy m n with h1 | rfl | h1
    · have h2 := pos_le_of_lt h1
      exact (by linarith : pos n / 2 ≤ pos m - pos n).trans (le_abs_self _)
    · exact (h rfl).elim
    · have h2 := pos_le_of_lt h1
      rw [abs_sub_comm]
      exact (by linarith : pos n / 2 ≤ pos n - pos m).trans (le_abs_self _)

instance : CompactSpace (Comb teeth) :=
  isCompact_iff_compactSpace.mp (isCompact_comb isClosed_teeth)

section First

/-- The largest first coordinate and the least second coordinate are attained in one point. -/
theorem exists_first (K : SubcontinuumHyperspace (Comb teeth)) :
    ∃ p ∈ K.val.val, (∀ z ∈ K.val.val, z.val.1 ≤ p.val.1) ∧ ∀ z ∈ K.val.val, p.val.2 ≤ z.val.2 := by
  obtain ⟨u, hu, hu'⟩ := K.val.property.1.isCompact.exists_isMaxOn K.val.property.2
    (f := fun z : Comb teeth ↦ z.val.1) (by fun_prop)
  obtain ⟨v, hv, hv'⟩ := K.val.property.1.isCompact.exists_isMinOn K.val.property.2
    (f := fun z : Comb teeth ↦ z.val.2) (by fun_prop)
  have hu1 : ∀ z ∈ K.val.val, z.val.1 ≤ u.val.1 := fun z hz ↦ hu' hz
  have hv1 : ∀ z ∈ K.val.val, v.val.2 ≤ z.val.2 := fun z hz ↦ hv' hz
  rcases (hu1 v hv).eq_or_lt with h | h
  · exact ⟨v, hv, fun z hz ↦ (hu1 z hz).trans h.symm.le, hv1⟩
  · have h1 := along_val (T := teeth) u.property.1
    refine ⟨along teeth u.val.1, base_mem countable_teeth K.val.property.1
      K.property.isPreconnected hv hu (by rw [h1]) (by rw [h1]; exact h.le) (by rw [h1]) h,
      fun z hz ↦ ?_, fun z _ ↦ ?_⟩
    · rw [h1]
      exact hu1 z hz
    · rw [h1]
      exact z.property.2.1.1

/-- The first point of a subcontinuum. -/
noncomputable def first (K : SubcontinuumHyperspace (Comb teeth)) : Comb teeth :=
  (exists_first K).choose

theorem first_mem (K : SubcontinuumHyperspace (Comb teeth)) : first K ∈ K.val.val :=
  (exists_first K).choose_spec.1

theorem le_first {K : SubcontinuumHyperspace (Comb teeth)} {z : Comb teeth} (hz : z ∈ K.val.val) :
    z.val.1 ≤ (first K).val.1 := (exists_first K).choose_spec.2.1 z hz

theorem first_le {K : SubcontinuumHyperspace (Comb teeth)} {z : Comb teeth} (hz : z ∈ K.val.val) :
    (first K).val.2 ≤ z.val.2 := (exists_first K).choose_spec.2.2 z hz

theorem first_eq {K : SubcontinuumHyperspace (Comb teeth)} {p : Comb teeth} (hp : p ∈ K.val.val)
    (h1 : ∀ z ∈ K.val.val, z.val.1 ≤ p.val.1) (h2 : ∀ z ∈ K.val.val, p.val.2 ≤ z.val.2) :
    first K = p :=
  Subtype.ext (Prod.ext (le_antisymm (h1 _ (first_mem K)) (le_first hp))
    (le_antisymm (first_le hp) (h2 _ (first_mem K))))

/-- If the first point does not lie on the base, the subcontinuum lies in a tooth. -/
theorem eq_first_of_pos {K : SubcontinuumHyperspace (Comb teeth)} (h : 0 < (first K).val.2)
    {z : Comb teeth} (hz : z ∈ K.val.val) : z.val.1 = (first K).val.1 := by
  by_contra hne
  have h1 := along_val (T := teeth) (first K).property.1
  have h2 := first_le (base_mem countable_teeth K.val.property.1 K.property.isPreconnected hz
    (first_mem K) (w := along teeth (first K).val.1) (by rw [h1]) (by rw [h1]; exact le_first hz)
    (by rw [h1]) ((le_first hz).lt_of_ne hne))
  rw [h1] at h2
  exact h.not_ge h2

theorem continuous_first : Continuous first := by
  have h1 (K : SubcontinuumHyperspace (Comb teeth)) :
      (first K).val = (sSup ((fun z : Comb teeth ↦ z.val.1) '' K.val.val),
        sInf ((fun z : Comb teeth ↦ z.val.2) '' K.val.val)) := by
    refine Prod.ext ?_ ?_
    · obtain ⟨p, hp, hpe⟩ := exists_eq_sSup (f := fun z : Comb teeth ↦ z.val.1) (by fun_prop) K.val
      exact le_antisymm (le_csSup (bddAbove_image (f := fun z : Comb teeth ↦ z.val.1) (by fun_prop)
        _) (mem_image_of_mem _ (first_mem K))) (hpe ▸ le_first hp)
    · obtain ⟨p, hp, hpe⟩ := exists_eq_sInf (f := fun z : Comb teeth ↦ z.val.2) (by fun_prop) K.val
      exact le_antisymm (hpe ▸ first_le hp) (csInf_le (bddBelow_image
        (f := fun z : Comb teeth ↦ z.val.2) (by fun_prop) _) (mem_image_of_mem _ (first_mem K)))
  refine continuous_induced_rng.mpr (Continuous.congr ?_ fun K ↦ (h1 K).symm)
  exact ((continuous_sSup (f := fun z : Comb teeth ↦ z.val.1) (by fun_prop)).comp
    continuous_subtypeVal).prodMk ((continuous_sInf (f := fun z : Comb teeth ↦ z.val.2)
      (by fun_prop)).comp continuous_subtypeVal)

end First

section Frames

private noncomputable def clip (s : ℝ) : ℝ := max 0 (min 4 s)

private theorem clip_eq {s : ℝ} (h0 : 0 ≤ s) (h4 : s ≤ 4) : clip s = s := by
  unfold clip
  rw [min_eq_right h4, max_eq_right h0]

private theorem clip_nonneg (s : ℝ) : 0 ≤ clip s := le_max_left _ _

private theorem clip_le (s : ℝ) : clip s ≤ 4 := max_le (by norm_num) (min_le_left _ _)

private theorem clip_pos {s : ℝ} : 0 < clip s ↔ 0 < s := by
  unfold clip
  rw [lt_max_iff, lt_min_iff]
  constructor
  · rintro (h | h)
    exacts [(lt_irrefl _ h).elim, h.2]
  · exact fun h ↦ .inr ⟨by norm_num, h⟩

private theorem clip_mono {s t : ℝ} (h : s ≤ t) : clip s ≤ clip t :=
  max_le_max le_rfl (min_le_min le_rfl h)

private theorem clip_of_lt {s : ℝ} (h0 : 0 < clip s) (h4 : clip s < 4) : clip s = s := by
  refine clip_eq (clip_pos.mp h0).le ?_
  by_contra h
  push Not at h
  unfold clip at h4
  rw [min_eq_left h.le] at h4
  exact lt_irrefl _ ((le_max_right _ _).trans_lt h4)

private theorem continuous_clip : Continuous clip := by
  unfold clip
  fun_prop

private noncomputable def height (a : ℝ) (i : Fin 3) (z : ℝ × ℝ) : ℝ :=
  ![16 / a * (z.1 - a), 16 / a * z.2 - 32 / a ^ 2 * |z.1 - a|, 16 / a * (a - z.1)] i

private noncomputable def path (a : ℝ) (i : Fin 3) (s : ℝ) : ℝ × ℝ :=
  ![(a + a / 16 * clip s, 0), (a, a / 16 * clip s), (a - a / 16 * clip s, 0)] i

private theorem path_mem (n : ℕ) (i : Fin 3) (s : ℝ) : path (pos n) i s ∈ Comb teeth := by
  have h0 := pos_pos n
  have h1 := pos_le_half n
  have h2 := clip_nonneg s
  have h3 := clip_le s
  have h4 : pos n / 16 * clip s ≤ pos n / 4 := by nlinarith
  have h5 : 0 ≤ pos n / 16 * clip s := by positivity
  match i with
  | 0 =>
    change (pos n + pos n / 16 * clip s, (0 : ℝ)) ∈ Comb teeth
    exact ⟨⟨by simp only; linarith, by simp only; linarith⟩, ⟨le_rfl, zero_le_one⟩, .inl rfl⟩
  | 1 =>
    change (pos n, pos n / 16 * clip s) ∈ Comb teeth
    exact ⟨⟨h0.le, by simp only; linarith⟩, ⟨h5, by simp only; linarith⟩, .inr (pos_mem n)⟩
  | 2 =>
    change (pos n - pos n / 16 * clip s, (0 : ℝ)) ∈ Comb teeth
    exact ⟨⟨by simp only; linarith, by simp only; linarith⟩, ⟨le_rfl, zero_le_one⟩, .inl rfl⟩

private theorem height_pos (n : ℕ) (z : Comb teeth) :
    (0 < height (pos n) 0 z.val ↔ pos n < z.val.1) ∧
      (0 < height (pos n) 1 z.val ↔ z.val.1 = pos n ∧ 0 < z.val.2) ∧
      (0 < height (pos n) 2 z.val ↔ z.val.1 < pos n) := by
  have h0 := pos_pos n
  have h1 : 0 < 16 / pos n := by positivity
  refine ⟨?_, ?_, ?_⟩
  · change 0 < 16 / pos n * (z.val.1 - pos n) ↔ _
    rw [mul_pos_iff_of_pos_left h1, sub_pos]
  · change 0 < 16 / pos n * z.val.2 - 32 / pos n ^ 2 * |z.val.1 - pos n| ↔ _
    constructor
    · intro h
      by_cases h2 : z.val.1 = pos n
      · refine ⟨h2, ?_⟩
        rw [h2, sub_self, abs_zero, mul_zero, sub_zero, mul_pos_iff_of_pos_left h1] at h
        exact h
      · exfalso
        have h3 : 0 ≤ 32 / pos n ^ 2 * |z.val.1 - pos n| := by positivity
        rcases z.property.2.2 with h4 | h4
        · rw [h4, mul_zero] at h
          linarith
        · have h5 := half_le_abs h4 h2
          have h6 : 16 / pos n * z.val.2 ≤ 16 / pos n :=
            mul_le_of_le_one_right h1.le z.property.2.1.2
          have h7 : 32 / pos n ^ 2 * (pos n / 2) ≤ 32 / pos n ^ 2 * |z.val.1 - pos n| :=
            mul_le_mul_of_nonneg_left h5 (by positivity)
          have h8 : 32 / pos n ^ 2 * (pos n / 2) = 16 / pos n := by
            field
          linarith
    · rintro ⟨h2, h3⟩
      rw [h2, sub_self, abs_zero, mul_zero, sub_zero]
      positivity
  · change 0 < 16 / pos n * (pos n - z.val.1) ↔ _
    rw [mul_pos_iff_of_pos_left h1, sub_pos]

private theorem continuous_path (a : ℝ) (i : Fin 3) : Continuous (path a i) := by
  have := continuous_clip
  match i with
  | 0 => exact (by fun_prop : Continuous fun s ↦ (a + a / 16 * clip s, (0 : ℝ)))
  | 1 => exact (by fun_prop : Continuous fun s ↦ (a, a / 16 * clip s))
  | 2 => exact (by fun_prop : Continuous fun s ↦ (a - a / 16 * clip s, (0 : ℝ)))

private theorem continuous_height (a : ℝ) (i : Fin 3) : Continuous (height a i) := by
  match i with
  | 0 => exact (by fun_prop : Continuous fun z : ℝ × ℝ ↦ 16 / a * (z.1 - a))
  | 1 => exact (by fun_prop : Continuous fun z : ℝ × ℝ ↦ 16 / a * z.2 - 32 / a ^ 2 * |z.1 - a|)
  | 2 => exact (by fun_prop : Continuous fun z : ℝ × ℝ ↦ 16 / a * (a - z.1))

private theorem height_path {a : ℝ} (ha : 0 < a) (i : Fin 3) {s : ℝ} (h0 : 0 ≤ s) (h4 : s ≤ 4) :
    height a i (path a i s) = s := by
  match i with
  | 0 =>
    change 16 / a * (a + a / 16 * clip s - a) = s
    rw [clip_eq h0 h4]
    field
  | 1 =>
    change 16 / a * (a / 16 * clip s) - 32 / a ^ 2 * |a - a| = s
    rw [clip_eq h0 h4, sub_self, abs_zero]
    field
  | 2 =>
    change 16 / a * (a - (a - a / 16 * clip s)) = s
    rw [clip_eq h0 h4]
    field

private theorem path_height (n : ℕ) (i : Fin 3) (z : Comb teeth) (h0 : 0 < height (pos n) i z.val)
    (h4 : height (pos n) i z.val < 4) :
    path (pos n) i (height (pos n) i z.val) = z.val := by
  have ha := pos_pos n
  obtain ⟨h1, h2, h3⟩ := height_pos n z
  have h5 (t : ℝ) (ht : 16 / pos n * t < 4) : t < pos n / 2 := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ ha] at ht
    linarith
  have h7 (h8 : |z.val.1 - pos n| < pos n / 2) (h9 : z.val.1 ≠ pos n) : z.val.2 = 0 :=
    z.property.2.2.resolve_right fun h10 ↦ (half_le_abs h10 h9).not_gt h8
  match i with
  | 0 =>
    have h6 := h1.mp h0
    change 16 / pos n * (z.val.1 - pos n) < 4 at h4
    have h8 := h7 (by rw [abs_of_pos (sub_pos.mpr h6)]; exact h5 _ h4) h6.ne'
    change (pos n + pos n / 16 * clip (16 / pos n * (z.val.1 - pos n)), (0 : ℝ)) = z.val
    rw [clip_eq (mul_nonneg (by positivity) (sub_nonneg.mpr h6.le)) h4.le]
    exact Prod.ext (by simp only; field) h8.symm
  | 1 =>
    obtain ⟨h6, h8⟩ := h2.mp h0
    change 16 / pos n * z.val.2 - 32 / pos n ^ 2 * |z.val.1 - pos n| < 4 at h4
    change (pos n, pos n / 16 * clip (16 / pos n * z.val.2 -
      32 / pos n ^ 2 * |z.val.1 - pos n|)) = z.val
    rw [h6, sub_self, abs_zero, mul_zero, sub_zero] at h4 ⊢
    rw [clip_eq (mul_nonneg (by positivity) h8.le) h4.le]
    exact Prod.ext h6.symm (by simp only; field)
  | 2 =>
    have h6 := h3.mp h0
    change 16 / pos n * (pos n - z.val.1) < 4 at h4
    have h8 := h7 (by rw [abs_sub_comm, abs_of_pos (sub_pos.mpr h6)]; exact h5 _ h4) h6.ne
    change (pos n - pos n / 16 * clip (16 / pos n * (pos n - z.val.1)), (0 : ℝ)) = z.val
    rw [clip_eq (mul_nonneg (by positivity) (sub_nonneg.mpr h6.le)) h4.le]
    exact Prod.ext (by simp only; field) h8.symm

private theorem path_zero (a : ℝ) (i : Fin 3) : path a i 0 = (a, 0) := by
  have h1 : clip 0 = 0 := clip_eq le_rfl (by norm_num)
  match i with
  | 0 =>
    change (a + a / 16 * clip 0, (0 : ℝ)) = _
    rw [h1, mul_zero, add_zero]
  | 1 =>
    change (a, a / 16 * clip 0) = _
    rw [h1, mul_zero]
  | 2 =>
    change (a - a / 16 * clip 0, (0 : ℝ)) = _
    rw [h1, mul_zero, sub_zero]

/-- The star neighbourhood of the foot of a tooth. The leg `0` belongs to the root, the leg `1` is
in the tooth. -/
noncomputable def frame (n : ℕ) : Frame (Fin 3) (Comb teeth) where
  leg i s := ⟨path (pos n) i s, path_mem n i s⟩
  ht i z := clip (height (pos n) i z.val)
  vertex := ⟨path (pos n) 0 0, path_mem n 0 0⟩
  continuous_leg i := (continuous_path _ i).subtype_mk _
  continuous_ht i := continuous_clip.comp ((continuous_height _ i).comp continuous_subtypeVal)
  ht_nonneg i z := clip_nonneg _
  ht_le i z := clip_le _
  leg_zero i := Subtype.ext ((path_zero _ i).trans (path_zero _ 0).symm)
  ht_leg i s h0 h4 := by
    dsimp only
    rw [height_path (pos_pos n) i h0 h4, clip_eq h0 h4]
  leg_ht i z h0 h4 := by
    have h5 := clip_of_lt h0 h4
    rw [h5] at h4
    refine Subtype.ext ?_
    dsimp only
    rw [h5]
    exact path_height n i z (clip_pos.mp h0) h4
  eq_vertex z h := by
    obtain ⟨h1, h2, h3⟩ := height_pos n z
    have h4 (i : Fin 3) : ¬ 0 < height (pos n) i z.val := fun h5 ↦
      (clip_pos.mpr h5).ne' (h i)
    have h5 : z.val.1 = pos n :=
      le_antisymm (not_lt.mp fun h ↦ h4 0 (h1.mpr h)) (not_lt.mp fun h ↦ h4 2 (h3.mpr h))
    refine Subtype.ext ((Prod.ext h5 ?_).trans (path_zero _ 0).symm)
    exact le_antisymm (not_lt.mp fun h ↦ h4 1 (h2.mpr ⟨h5, h⟩)) z.property.2.1.1
  disj i j z hij h := by
    obtain ⟨h1, h2, h3⟩ := height_pos n z
    refine le_antisymm (not_lt.mp fun h' ↦ ?_) (clip_nonneg _)
    rw [clip_pos] at h h'
    match i, j with
    | 0, 0 | 1, 1 | 2, 2 => exact hij rfl
    | 0, 1 => exact (h1.mp h).ne' (h2.mp h').1
    | 0, 2 => exact lt_asymm (h1.mp h) (h3.mp h')
    | 1, 0 => exact (h1.mp h').ne' (h2.mp h).1
    | 1, 2 => exact (h3.mp h').ne (h2.mp h).1
    | 2, 0 => exact lt_asymm (h1.mp h') (h3.mp h)
    | 2, 1 => exact (h3.mp h).ne (h2.mp h').1

/-- The first point map is a first point map for all frames. -/
theorem first_frame (n : ℕ) : First (frame n) 0 first where
  continuous := continuous_first
  mem := first_mem
  root K p hp := by
    have h0 := pos_pos n
    refine clip_mono (mul_le_mul_of_nonneg_left (sub_le_sub_right (le_first hp) _) ?_)
    positivity
  branch K j hj p hp := by
    have h0 := pos_pos n
    match j with
    | 0 => exact (hj rfl).elim
    | 1 =>
      by_cases h1 : 0 < height (pos n) 1 (first K).val
      · obtain ⟨h2, h3⟩ := (height_pos n (first K)).2.1.mp h1
        have h4 := eq_first_of_pos h3 hp
        refine clip_mono ?_
        change 16 / pos n * (first K).val.2 - 32 / pos n ^ 2 * |(first K).val.1 - pos n| ≤
          16 / pos n * p.val.2 - 32 / pos n ^ 2 * |p.val.1 - pos n|
        rw [h4]
        exact sub_le_sub_right (mul_le_mul_of_nonneg_left (first_le hp) (by positivity)) _
      · have h2 : clip (height (pos n) 1 (first K).val) = 0 :=
          le_antisymm (not_lt.mp fun h ↦ h1 (clip_pos.mp h)) (clip_nonneg _)
        exact h2.trans_le (clip_nonneg _)
    | 2 =>
      refine clip_mono (mul_le_mul_of_nonneg_left (sub_le_sub_left (le_first hp) _) ?_)
      positivity

/-- The ends of the short legs. -/
theorem frame_leg (n : ℕ) : ((frame n).leg 0 1).val = (pos n + pos n / 16, 0) ∧
    ((frame n).leg 1 1).val = (pos n, pos n / 16) ∧
      ((frame n).leg 2 1).val = (pos n - pos n / 16, 0) := by
  have h1 : clip 1 = 1 := clip_eq zero_le_one (by norm_num)
  refine ⟨?_, ?_, ?_⟩
  · change (pos n + pos n / 16 * clip 1, (0 : ℝ)) = _
    rw [h1, mul_one]
  · change (pos n, pos n / 16 * clip 1) = _
    rw [h1, mul_one]
  · change (pos n - pos n / 16 * clip 1, (0 : ℝ)) = _
    rw [h1, mul_one]

/-- The points of small height are near the foot of the tooth. -/
theorem abs_le_of_mem_ball {n : ℕ} {z : Comb teeth} (hz : z ∈ (frame n).ball) :
    |z.val.1 - pos n| ≤ pos n / 16 ∧ z.val.2 ≤ pos n / 16 := by
  have ha := pos_pos n
  obtain ⟨i, s, hs, rfl⟩ := mem_iUnion.mp ((frame n).mem_star_iff'.mpr hz)
  have h1 : clip s = s := clip_eq hs.1 (by linarith [hs.2])
  have h2 : 0 ≤ pos n / 16 * s := mul_nonneg (by positivity) hs.1
  have h3 : pos n / 16 * s ≤ pos n / 16 := mul_le_of_le_one_right (by positivity) hs.2
  match i with
  | 0 =>
    change |pos n + pos n / 16 * clip s - pos n| ≤ _ ∧ (0 : ℝ) ≤ _
    rw [h1, add_sub_cancel_left, abs_of_nonneg h2]
    exact ⟨h3, by positivity⟩
  | 1 =>
    change |pos n - pos n| ≤ _ ∧ pos n / 16 * clip s ≤ _
    rw [h1, sub_self, abs_zero]
    exact ⟨by positivity, h3⟩
  | 2 =>
    change |pos n - pos n / 16 * clip s - pos n| ≤ _ ∧ (0 : ℝ) ≤ _
    rw [h1, abs_sub_comm, sub_sub_cancel, abs_of_nonneg h2]
    exact ⟨h3, by positivity⟩

/-- The foot of a tooth. -/
theorem mem_ball_of_eq {n : ℕ} {z : Comb teeth} (hz : z.val = (pos n, 0)) :
    z ∈ (frame n).ball := by
  have h1 : z = (frame n).leg 0 0 := Subtype.ext (hz.trans (path_zero _ 0).symm)
  rw [h1]
  exact (frame n).leg_mem_ball ⟨le_rfl, zero_le_one⟩

end Frames

end TopologyByExample.LimitComb
