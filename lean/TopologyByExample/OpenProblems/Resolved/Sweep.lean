/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.Deep
import Mathlib.Tactic

/-!
# Sweeping a cell inside a space of the same dimension

Let `F` be a compact metric space of dimension at most `n`, and `h` a homotopy of an embedded
`n`-cell of `F`. If a point of the interior of the cell is not met by the boundary of the cell
during the homotopy, then it lies in the final image of the cell (`sweep`). The proof uses the
theorem on partitions: otherwise `n + 1` real functions on `F` without common zero would pull back
to functions on a cube with opposite signs on opposite faces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {F : Type} [MetricSpace F] {n : ℕ}

/-- In a space of dimension at most `n` there are `n + 1` real functions without common zero which
separate given pairs of disjoint closed sets. -/
theorem exists_functions (hF : TopologyByExample.CoveringDimLe F n) (A B : Fin (n + 1) → Set F)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i)) (hd : ∀ i, Disjoint (A i) (B i))
    (hAn : ∀ i, (A i).Nonempty) (hBn : ∀ i, (B i).Nonempty) :
    ∃ f : Fin (n + 1) → F → ℝ, (∀ i, Continuous (f i)) ∧ (∀ i, ∀ x ∈ A i, f i x < 0) ∧
      (∀ i, ∀ x ∈ B i, 0 < f i x) ∧ ∀ x, ∃ i, f i x ≠ 0 := by
  obtain ⟨L, hL, hL0⟩ :=
    Solutions.Deep1PolishHighDimTD.exists_empty_iInter_partitions_of_coveringDimLe hF A B
      fun i ↦ ⟨hA i, hB i, hd i⟩
  choose hLc U V hU hV hUV hAU hBV hLe using hL
  have hUn : ∀ i, ((U i)ᶜ).Nonempty := fun i ↦
    (hBn i).mono fun x hx h ↦ disjoint_left.1 (hUV i) h (hBV i hx)
  have hVn : ∀ i, ((V i)ᶜ).Nonempty := fun i ↦
    (hAn i).mono fun x hx h ↦ disjoint_left.1 (hUV i) (hAU i hx) h
  have hpos : ∀ {W : Set F}, IsOpen W → (Wᶜ).Nonempty → ∀ x ∈ W, 0 < Metric.infDist x Wᶜ :=
    fun hW hn x hx ↦ (hW.isClosed_compl.notMem_iff_infDist_pos hn).1 (notMem_compl_iff.2 hx)
  have hz : ∀ {W : Set F}, ∀ x ∉ W, Metric.infDist x Wᶜ = 0 :=
    fun x hx ↦ Metric.infDist_zero_of_mem hx
  refine ⟨fun i x ↦ Metric.infDist x (V i)ᶜ - Metric.infDist x (U i)ᶜ, fun i ↦
    (Metric.continuous_infDist_pt _).sub (Metric.continuous_infDist_pt _), fun i x hx ↦ ?_,
    fun i x hx ↦ ?_, fun x ↦ ?_⟩
  · have h1 := hpos (hU i) (hUn i) x (hAU i hx)
    have h2 := hz x (disjoint_left.1 (hUV i) (hAU i hx))
    simp only [h2]
    linarith
  · have h1 := hpos (hV i) (hVn i) x (hBV i hx)
    have h2 := hz x (disjoint_right.1 (hUV i) (hBV i hx))
    simp only [h2]
    linarith
  · have h1 : x ∉ ⋂ i, L i := by
      rw [hL0]
      exact notMem_empty x
    obtain ⟨i, hi⟩ := not_forall.1 (mt mem_iInter.2 h1)
    refine ⟨i, ?_⟩
    have h2 : x ∈ U i ∪ V i := by rwa [hLe i]
    rcases h2 with h2 | h2
    · have h3 := hpos (hU i) (hUn i) x h2
      have h4 := hz x (disjoint_left.1 (hUV i) h2)
      simp only [h4]
      linarith
    · have h3 := hpos (hV i) (hVn i) x h2
      have h4 := hz x (disjoint_right.1 (hUV i) h2)
      simp only [h4]
      linarith

/-- Real functions on a cube with opposite signs on opposite faces have a common zero. -/
theorem exists_common_zero {m : ℕ} (P : Fin m → (Fin m → ℝ) → ℝ) (hP : ∀ i, Continuous (P i))
    (h0 : ∀ i x, x i = -2 → P i x < 0) (h1 : ∀ i x, x i = 2 → 0 < P i x) :
    ∃ x, ∀ i, P i x = 0 := by
  let q : (Fin m → I) → Fin m → ℝ := fun x i ↦ 4 * (x i : ℝ) - 2
  have hq : Continuous q := by fun_prop
  obtain ⟨x, hx⟩ := PolishSpaces.cube_partition_nonempty_iInter m
    (fun i ↦ {x | P i (q x) = 0}) fun i ↦ by
    refine ⟨isClosed_eq ((hP i).comp hq) continuous_const, {x | P i (q x) < 0},
      {x | 0 < P i (q x)}, isOpen_lt ((hP i).comp hq) continuous_const,
      isOpen_lt continuous_const ((hP i).comp hq), disjoint_left.2 fun x hx hx' ↦ by
        rw [mem_ofPred_eq] at hx hx'
        exact lt_asymm hx hx', fun x hx ↦ h0 i _ ?_, fun x hx ↦ h1 i _ ?_, ?_⟩
    · rw [mem_ofPred_eq] at hx
      simp only [q, hx]
      norm_num
    · rw [mem_ofPred_eq] at hx
      simp only [q, hx]
      norm_num
    · ext x
      exact lt_or_lt_iff_ne (a := P i (q x)) (b := 0)
  exact ⟨q x, fun i ↦ mem_iInter.1 hx i⟩

/-- A convex combination of two numbers of the same sign is not zero. -/
theorem combo_ne_zero {a b s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) (h : 0 < a ∧ 0 < b ∨ a < 0 ∧ b < 0) :
    (1 - s) * a + s * b ≠ 0 := by
  rcases h with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · rcases h0.eq_or_lt with rfl | hs
    · simpa using ha.ne'
    · nlinarith [mul_pos hs hb, mul_nonneg (sub_nonneg.2 h1) ha.le]
  · rcases h0.eq_or_lt with rfl | hs
    · simpa using ha.ne
    · nlinarith [mul_neg_of_pos_of_neg hs hb,
        mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.2 h1) ha.le]

/-- The coordinatewise projection to the unit cube. -/
def clip (z : Fin n → ℝ) : Fin n → ℝ := fun i ↦ max (-1) (min 1 (z i))

theorem continuous_clip : Continuous (clip (n := n)) := by
  unfold clip
  fun_prop

theorem clip_eq {z : Fin n → ℝ} (hz : ‖z‖ ≤ 1) : clip z = z := by
  funext i
  have h1 := abs_le.1 ((norm_le_pi_norm z i).trans hz)
  change max (-1) (min 1 (z i)) = z i
  rw [min_eq_right h1.2, max_eq_right h1.1]

theorem norm_clip {z : Fin n → ℝ} (hz : 1 < ‖z‖) : ‖clip z‖ = 1 := by
  refine le_antisymm ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun i ↦
    abs_le.2 ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩) ?_
  obtain ⟨i, hi⟩ : ∃ i, 1 < |z i| := by
    by_contra h1
    push Not at h1
    exact absurd ((pi_norm_le_iff_of_nonneg zero_le_one).2 h1) hz.not_ge
  refine le_trans ?_ (norm_le_pi_norm (clip z) i)
  change 1 ≤ |max (-1) (min 1 (z i))|
  rcases lt_abs.1 hi with h1 | h1
  · rw [min_eq_left h1.le]
    norm_num
  · rw [min_eq_right (by linarith), max_eq_left (by linarith)]
    norm_num

/-- Functions on a cylinder over the cube with prescribed signs on the boundary have a common
zero. -/
theorem exists_zero {G : Fin (n + 1) → ℝ × (Fin n → ℝ) → ℝ} (hG : ∀ i, Continuous (G i))
    {z₀ : Fin n → ℝ} {ε : ℝ} (hε : 0 < ε) (hεz : ε ≤ 1 - ‖z₀‖)
    (hK : ∀ t ∈ Icc (0 : ℝ) 1, ∀ z, ‖z‖ ≤ 1 → t = 1 ∨ ‖z‖ = 1 → 0 < G (Fin.last n) (t, z))
    (hn : ∀ z, ‖z - z₀‖ ≤ ε / 2 → G (Fin.last n) (0, z) < 0)
    (hf : ∀ z, ‖z‖ ≤ 1 → ε ≤ ‖z - z₀‖ → 0 < G (Fin.last n) (0, z))
    (hA : ∀ i : Fin n, ∀ z, ‖z - z₀‖ ≤ ε → z i - z₀ i ≤ -(ε / 2) → G i.castSucc (0, z) < 0)
    (hB : ∀ i : Fin n, ∀ z, ‖z - z₀‖ ≤ ε → ε / 2 ≤ z i - z₀ i → 0 < G i.castSucc (0, z)) :
    ∃ x, ∀ i, G i x = 0 := by
  by_contra hcon
  push Not at hcon
  have hz₀ : ‖z₀‖ < 1 := by linarith
  have hε1 : ε ≤ 1 := by linarith [norm_nonneg z₀]
  let S : (Fin n → ℝ) → ℝ := fun z ↦ ‖z - z₀‖
  have hS : Continuous S := (continuous_id.sub continuous_const).norm
  let T : (Fin (n + 1) → ℝ) → ℝ := fun x ↦ x (Fin.last n)
  let Z : (Fin (n + 1) → ℝ) → Fin n → ℝ := fun x i ↦ x i.castSucc
  let τ : (Fin (n + 1) → ℝ) → ℝ := fun x ↦ max 0 (min 1 (T x))
  let ζ : (Fin (n + 1) → ℝ) → Fin n → ℝ := fun x ↦ clip (Z x)
  have hT : Continuous T := by fun_prop
  have hZ : Continuous Z := by fun_prop
  have hτ : Continuous τ := by fun_prop
  have hζ : Continuous ζ := continuous_clip.comp hZ
  let s : (Fin (n + 1) → ℝ) → ℝ := fun x ↦
    min 1 (max |T x - τ x| ‖Z x - ζ x‖ / (ε / 16))
  have hs : Continuous s := by
    refine continuous_const.min (Continuous.div_const (Continuous.max ?_ ?_) _)
    · exact (hT.sub hτ).abs
    · exact (hZ.sub hζ).norm
  have hs0 : ∀ x, 0 ≤ s x := fun x ↦ le_min zero_le_one
    (div_nonneg ((abs_nonneg _).trans (le_max_left _ _)) (by positivity))
  have hs1 : ∀ x, s x ≤ 1 := fun x ↦ min_le_left _ _
  let g : (Fin (n + 1) → ℝ) → ℝ × (Fin n → ℝ) := fun x ↦ (τ x, ζ x)
  have hg : Continuous g := hτ.prodMk hζ
  let j : Fin (n + 1) → (Fin (n + 1) → ℝ) → ℝ := Fin.lastCases
    (fun x ↦ S (Z x) - 3 * ε / 4 + 3 * T x) fun i x ↦ Z x i - z₀ i
  have hjl : j (Fin.last n) = fun x ↦ S (Z x) - 3 * ε / 4 + 3 * T x := Fin.lastCases_last
  have hjc : ∀ i : Fin n, j i.castSucc = fun x ↦ Z x i - z₀ i := fun i ↦
    Fin.lastCases_castSucc ..
  have hj : ∀ i, Continuous (j i) := fun i ↦ by
    induction i using Fin.lastCases with
    | last =>
      rw [hjl]
      exact ((hS.comp hZ).sub continuous_const).add (continuous_const.mul hT)
    | cast i => rw [hjc]; fun_prop
  have hζZ : ∀ x, ‖Z x‖ ≤ 1 → ζ x = Z x := fun x hx ↦ clip_eq hx
  have hs_face : ∀ x, (∃ i, |x i| = 2) → s x = 1 := by
    rintro x ⟨i, hi⟩
    refine min_eq_left ((one_le_div (by positivity)).2 ?_)
    have h16 : ε / 16 ≤ 1 := by linarith
    refine h16.trans ?_
    induction i using Fin.lastCases with
    | last =>
      refine le_max_of_le_left ?_
      change 1 ≤ |x (Fin.last n) - max 0 (min 1 (x (Fin.last n)))|
      rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 2)).1 hi with h1 | h1 <;> rw [h1] <;> norm_num
    | cast i =>
      refine le_max_of_le_right (le_trans ?_ (norm_le_pi_norm (Z x - ζ x) i))
      change 1 ≤ |x i.castSucc - max (-1) (min 1 (x i.castSucc))|
      rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 2)).1 hi with h1 | h1 <;> rw [h1] <;> norm_num
  let R : (Fin (n + 1) → ℝ) → Fin (n + 1) → ℝ := fun x i ↦ max (-2) (min 2 (x i))
  have hR : Continuous R := by fun_prop
  have hR2 : ∀ x i, |R x i| ≤ 2 := fun x i ↦
    abs_le.2 ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
  have hz₀i : ∀ i, |z₀ i| < 1 := fun i ↦ (norm_le_pi_norm z₀ i).trans_lt hz₀
  obtain ⟨x, hx⟩ := exists_common_zero
    (fun i x ↦ (1 - s (R x)) * G i (g (R x)) + s (R x) * j i (R x))
    (fun i ↦ ((continuous_const.sub (hs.comp hR)).mul ((hG i).comp (hg.comp hR))).add
      ((hs.comp hR).mul ((hj i).comp hR)))
    (fun i x hxi ↦ by
      have h1 : R x i = -2 := by simp [R, hxi]
      have h2 : s (R x) = 1 := hs_face _ ⟨i, (congrArg abs h1).trans (by norm_num)⟩
      simp only [h2]
      induction i using Fin.lastCases with
      | last =>
        rw [hjl]
        have h3 : S (Z (R x)) ≤ 3 := by
          refine (norm_sub_le _ _).trans ?_
          have : ‖Z (R x)‖ ≤ 2 := (pi_norm_le_iff_of_nonneg (by norm_num)).2 fun i ↦ hR2 x _
          linarith
        have h4 : T (R x) = -2 := h1
        dsimp only
        rw [h4]
        linarith
      | cast i =>
        rw [hjc]
        have h4 : Z (R x) i = -2 := h1
        have h5 := (abs_lt.1 (hz₀i i)).1
        dsimp only
        rw [h4]
        linarith)
    (fun i x hxi ↦ by
      have h1 : R x i = 2 := by simp [R, hxi]
      have h2 : s (R x) = 1 := hs_face _ ⟨i, (congrArg abs h1).trans (by norm_num)⟩
      simp only [h2]
      induction i using Fin.lastCases with
      | last =>
        rw [hjl]
        have h3 : 0 ≤ S (Z (R x)) := norm_nonneg _
        have h4 : T (R x) = 2 := h1
        dsimp only
        rw [h4]
        linarith
      | cast i =>
        rw [hjc]
        have h4 : Z (R x) i = 2 := h1
        have h5 := (abs_lt.1 (hz₀i i)).2
        dsimp only
        rw [h4]
        linarith)
  -- there is no common zero
  generalize R x = y at hx
  have hfar : ∀ {i a b}, G i (g y) = a → j i y = b → (0 < a ∧ 0 < b ∨ a < 0 ∧ b < 0) → False :=
    fun {i a b} ha hb' hab ↦ combo_ne_zero (hs0 y) (hs1 y) (ha ▸ hb' ▸ hab) (hx i)
  have hone : s y = 1 → Z y ≠ z₀ → False := fun h1 h2 ↦ h2 (by
    funext i
    have := hx i.castSucc
    rw [h1, hjc] at this
    linarith)
  have hτ1 : τ y ∈ Icc (0 : ℝ) 1 := ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  by_cases hZ1 : 1 < ‖Z y‖
  · -- beside the cylinder
    have hne : Z y ≠ z₀ := fun h1 ↦ by
      rw [h1] at hZ1
      linarith
    by_cases ht : T y < -(ε / 16)
    · refine hone (min_eq_left ((one_le_div (by positivity)).2 (le_max_of_le_left ?_))) hne
      have h1 : τ y = 0 := max_eq_left ((min_le_right _ _).trans (by linarith))
      rw [h1, sub_zero, abs_of_neg (by linarith)]
      linarith
    · have hζ1 : ‖ζ y‖ = 1 := norm_clip hZ1
      refine hfar (i := Fin.last n) rfl rfl (Or.inl ⟨hK _ hτ1 _ hζ1.le (Or.inr hζ1), ?_⟩)
      rw [hjl]
      have h2 : ‖Z y‖ - ‖z₀‖ ≤ S (Z y) := norm_sub_norm_le _ _
      dsimp only
      linarith
  · rw [not_lt] at hZ1
    have hζy := hζZ y hZ1
    by_cases hT1 : 1 < T y
    · have h1 : τ y = 1 := by
        change max 0 (min 1 (T y)) = 1
        rw [min_eq_left hT1.le, max_eq_right zero_le_one]
      have hζ1 : ‖ζ y‖ ≤ 1 := by rwa [hζy]
      refine hfar (i := Fin.last n) rfl rfl (Or.inl ⟨hK _ hτ1 _ hζ1 (Or.inl h1), ?_⟩)
      rw [hjl]
      have h3 : 0 ≤ S (Z y) := norm_nonneg _
      dsimp only
      linarith
    · rw [not_lt] at hT1
      by_cases hT0 : 0 ≤ T y
      · -- inside the cylinder
        have h1 : τ y = T y := by
          change max 0 (min 1 (T y)) = T y
          rw [min_eq_right hT1, max_eq_right hT0]
        have h2 : s y = 0 := by
          simp only [s, h1, hζy, sub_self, abs_zero, norm_zero, max_self, zero_div]
          exact min_eq_right zero_le_one
        obtain ⟨i, hi⟩ := hcon (g y)
        have := hx i
        rw [h2] at this
        exact hi (by linarith)
      · -- below the cylinder
        rw [not_le] at hT0
        have h1 : τ y = 0 := max_eq_left ((min_le_right _ _).trans hT0.le)
        have h2 : g y = (0, Z y) := by simp only [g, h1, hζy]
        rcases le_or_gt (S (Z y)) (ε / 2) with h3 | h3
        · refine hfar (i := Fin.last n) rfl rfl (Or.inr ⟨h2 ▸ hn _ h3, ?_⟩)
          · rw [hjl]
            dsimp only
            linarith
        · rcases le_or_gt (S (Z y)) ε with h4 | h4
          · obtain ⟨i, hi⟩ : ∃ i, ε / 2 < |Z y i - z₀ i| := by
              by_contra h5
              push Not at h5
              exact absurd ((pi_norm_le_iff_of_nonneg (x := Z y - z₀) (by positivity)).2 h5)
                h3.not_ge
            rcases lt_abs.1 hi with h5 | h5
            · refine hfar (i := i.castSucc) rfl rfl (Or.inl ⟨h2 ▸ hB _ _ h4 h5.le, ?_⟩)
              · rw [hjc]
                dsimp only
                linarith
            · refine hfar (i := i.castSucc) rfl rfl (Or.inr ⟨h2 ▸ hA _ _ h4 (by linarith), ?_⟩)
              · rw [hjc]
                dsimp only
                linarith
          · by_cases ht : T y < -(ε / 16)
            · refine hone (min_eq_left ((one_le_div (by positivity)).2 (le_max_of_le_left ?_)))
                fun h5 ↦ ?_
              · rw [h1, sub_zero, abs_of_neg hT0]
                linarith
              · have h6 : S (Z y) = 0 := by
                  change ‖Z y - z₀‖ = 0
                  rw [h5, sub_self, norm_zero]
                linarith
            · refine hfar (i := Fin.last n) rfl rfl (Or.inl ⟨h2 ▸ hf _ hZ1 h4.le, ?_⟩)
              · rw [hjl]
                dsimp only
                linarith

/-- **Sweeping.** Let `h` be a homotopy of an embedded `n`-cell `h (0, ·)` in a compact metric
space of dimension at most `n`. A point of the interior of the cell which is not met by the
boundary of the cell during the homotopy lies in the final image of the cell. -/
public theorem sweep (hF : TopologyByExample.CoveringDimLe F n)
    {h : ℝ × (Fin n → ℝ) → F} (hh : Continuous h)
    (hi : InjOn (fun z ↦ h (0, z)) (Metric.closedBall 0 1)) {z₀ : Fin n → ℝ} (hz₀ : ‖z₀‖ < 1)
    (hb : ∀ t ∈ Icc (0 : ℝ) 1, ∀ z, ‖z‖ = 1 → h (t, z) ≠ h (0, z₀)) :
    ∃ z, ‖z‖ ≤ 1 ∧ h (1, z) = h (0, z₀) := by
  by_contra hcon
  push Not at hcon
  -- the track of the boundary and the final cell
  let K : Set F := h '' (Icc 0 1 ×ˢ Metric.sphere 0 1) ∪ h '' ({1} ×ˢ Metric.closedBall 0 1)
  have hK : IsClosed K :=
    (((isCompact_Icc.prod (isCompact_sphere _ _)).image hh).union
      ((isCompact_singleton.prod (isCompact_closedBall _ _)).image hh)).isClosed
  have hzK : h (0, z₀) ∉ K := by
    rintro (⟨⟨t, z⟩, ⟨ht, hz⟩, h1⟩ | ⟨⟨t, z⟩, ⟨ht, hz⟩, h1⟩)
    · exact hb t ht z (mem_sphere_zero_iff_norm.1 hz) h1
    · rw [mem_singleton_iff] at ht
      dsimp only at ht
      subst ht
      exact hcon z (mem_closedBall_zero_iff.1 hz) h1
  have hc : Continuous fun z ↦ h (0, z) := hh.comp (Continuous.prodMk_right 0)
  obtain ⟨r, hr, hrK⟩ := Metric.mem_nhds_iff.1
    (hc.continuousAt.preimage_mem_nhds (hK.isOpen_compl.mem_nhds hzK))
  obtain ⟨ε, hε, hεr, hεz⟩ : ∃ ε > 0, ε < r ∧ ε ≤ 1 - ‖z₀‖ :=
    ⟨min (r / 2) (1 - ‖z₀‖), lt_min (half_pos hr) (by linarith),
      (min_le_left _ _).trans_lt (half_lt_self hr), min_le_right _ _⟩
  have hε1 : ε ≤ 1 := by linarith [norm_nonneg z₀]
  have hball : ∀ z, ‖z - z₀‖ ≤ ε → ‖z‖ ≤ 1 := fun z hz ↦ by
    have := norm_le_norm_add_norm_sub' z z₀
    linarith
  have hball' : ∀ z, ‖z - z₀‖ ≤ ε → h (0, z) ∉ K := fun z hz ↦
    hrK (mem_ball_iff_norm.2 (hz.trans_lt hεr))
  -- the pairs of closed sets
  let S : (Fin n → ℝ) → ℝ := fun z ↦ ‖z - z₀‖
  have hS : Continuous S := (continuous_id.sub continuous_const).norm
  let c : (Fin n → ℝ) → F := fun z ↦ h (0, z)
  have himg : ∀ T : Set (Fin n → ℝ), IsClosed T → IsClosed (c '' (T ∩ Metric.closedBall 0 1)) :=
    fun T hT ↦ (((isCompact_closedBall _ _).inter_left hT).image hc).isClosed
  let A' : Fin n → Set (Fin n → ℝ) := fun i ↦ {z | S z ≤ ε ∧ z i - z₀ i ≤ -(ε / 2)}
  let B' : Fin n → Set (Fin n → ℝ) := fun i ↦ {z | S z ≤ ε ∧ ε / 2 ≤ z i - z₀ i}
  have hA' : ∀ i, IsClosed (A' i) := fun i ↦ (isClosed_le hS continuous_const).inter
    (isClosed_le (f := fun z : Fin n → ℝ ↦ z i - z₀ i) (by fun_prop) continuous_const)
  have hB' : ∀ i, IsClosed (B' i) := fun i ↦ (isClosed_le hS continuous_const).inter
    (isClosed_le (g := fun z : Fin n → ℝ ↦ z i - z₀ i) continuous_const (by fun_prop))
  let A₀ : Set (Fin n → ℝ) := {z | S z ≤ ε / 2}
  let B₀ : Set (Fin n → ℝ) := {z | ε ≤ S z}
  let A : Fin (n + 1) → Set F := Fin.lastCases (c '' (A₀ ∩ Metric.closedBall 0 1))
    fun i ↦ c '' (A' i ∩ Metric.closedBall 0 1)
  let B : Fin (n + 1) → Set F := Fin.lastCases (c '' (B₀ ∩ Metric.closedBall 0 1) ∪ K)
    fun i ↦ c '' (B' i ∩ Metric.closedBall 0 1)
  have hAl : A (Fin.last n) = c '' (A₀ ∩ Metric.closedBall 0 1) := Fin.lastCases_last
  have hAc : ∀ i : Fin n, A i.castSucc = c '' (A' i ∩ Metric.closedBall 0 1) := fun i ↦
    Fin.lastCases_castSucc ..
  have hBl : B (Fin.last n) = c '' (B₀ ∩ Metric.closedBall 0 1) ∪ K := Fin.lastCases_last
  have hBc : ∀ i : Fin n, B i.castSucc = c '' (B' i ∩ Metric.closedBall 0 1) := fun i ↦
    Fin.lastCases_castSucc ..
  have hshift : ∀ (i : Fin n) (a : ℝ), ‖Function.update z₀ i (z₀ i + a) - z₀‖ = |a| := by
    intro i a
    have h1 : Function.update z₀ i (z₀ i + a) - z₀ = Pi.single i a := by
      funext j
      by_cases hj : j = i
      · subst hj
        simp
      · simp [hj]
    rw [h1, Pi.norm_single, Real.norm_eq_abs]
  have hu : ∀ (i : Fin n) (a : ℝ), |a| ≤ ε →
      Function.update z₀ i (z₀ i + a) ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := fun i a ha ↦
    mem_closedBall_zero_iff.2 (hball _ (by rwa [hshift]))
  have hz₀b : z₀ ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := mem_closedBall_zero_iff.2 hz₀.le
  obtain ⟨f, hfc, hfA, hfB, hf0⟩ := exists_functions hF A B
    (fun i ↦ by
      induction i using Fin.lastCases with
      | last => rw [hAl]; exact himg _ (isClosed_le hS continuous_const)
      | cast i => rw [hAc]; exact himg _ (hA' i))
    (fun i ↦ by
      induction i using Fin.lastCases with
      | last => rw [hBl]; exact (himg _ (isClosed_le continuous_const hS)).union hK
      | cast i => rw [hBc]; exact himg _ (hB' i))
    (fun i ↦ by
      induction i using Fin.lastCases with
      | last =>
        rw [hAl, hBl]
        refine disjoint_left.2 ?_
        rintro _ ⟨z, ⟨hz, hz1⟩, rfl⟩ (⟨w, ⟨hw, hw1⟩, hzw⟩ | hzK')
        · have h1 : w = z := hi hw1 hz1 hzw
          subst h1
          have h2 : S w ≤ ε / 2 := hz
          have h3 : ε ≤ S w := hw
          linarith
        · have h2 : S z ≤ ε / 2 := hz
          exact hball' z (h2.trans (by linarith)) hzK'
      | cast i =>
        rw [hAc, hBc]
        refine disjoint_left.2 ?_
        rintro _ ⟨z, ⟨hz, hz1⟩, rfl⟩ ⟨w, ⟨hw, hw1⟩, hzw⟩
        have h1 : w = z := hi hw1 hz1 hzw
        subst h1
        have h2 := hz.2
        have h3 := hw.2
        linarith)
    (fun i ↦ by
      induction i using Fin.lastCases with
      | last =>
        rw [hAl]
        exact ⟨c z₀, z₀, ⟨by change ‖z₀ - z₀‖ ≤ ε / 2; rw [sub_self, norm_zero]; positivity,
          hz₀b⟩, rfl⟩
      | cast i =>
        rw [hAc]
        have h1 : |(-(ε / 2) : ℝ)| = ε / 2 := by rw [abs_neg, abs_of_pos (by positivity)]
        refine ⟨_, _, ⟨⟨?_, ?_⟩, hu i (-(ε / 2)) (by rw [h1]; linarith)⟩, rfl⟩
        · change ‖_‖ ≤ ε
          rw [hshift, h1]
          linarith
        · rw [Function.update_self]
          linarith)
    (fun i ↦ by
      induction i using Fin.lastCases with
      | last =>
        rw [hBl]
        exact ⟨h (1, z₀), Or.inr (Or.inr ⟨(1, z₀), ⟨rfl, hz₀b⟩, rfl⟩)⟩
      | cast i =>
        rw [hBc]
        have h1 : |ε / 2| = ε / 2 := abs_of_pos (by positivity)
        refine ⟨_, _, ⟨⟨?_, ?_⟩, hu i (ε / 2) (by rw [h1]; linarith)⟩, rfl⟩
        · change ‖_‖ ≤ ε
          rw [hshift, h1]
          linarith
        · rw [Function.update_self]
          linarith)
  have hfl : ∀ x ∈ K, 0 < f (Fin.last n) x := fun x h1 ↦ hfB _ _ (hBl ▸ Or.inr h1)
  obtain ⟨x, hx⟩ := exists_zero (G := fun i x ↦ f i (h x)) (fun i ↦ (hfc i).comp hh) hε hεz
    (fun t ht z hz h1 ↦ hfl _ (by
      rcases h1 with rfl | h1
      · exact Or.inr ⟨(1, z), ⟨rfl, mem_closedBall_zero_iff.2 hz⟩, rfl⟩
      · exact Or.inl ⟨(t, z), ⟨ht, mem_sphere_zero_iff_norm.2 h1⟩, rfl⟩))
    (fun z hz ↦ hfA _ _ (by
      rw [hAl]
      exact ⟨z, ⟨hz, mem_closedBall_zero_iff.2 (hball z (hz.trans (by linarith)))⟩, rfl⟩))
    (fun z hz h1 ↦ hfB _ _ (by
      rw [hBl]
      exact Or.inl ⟨z, ⟨h1, mem_closedBall_zero_iff.2 hz⟩, rfl⟩))
    (fun i z hz h1 ↦ hfA _ _ (by
      rw [hAc]
      exact ⟨z, ⟨⟨hz, h1⟩, mem_closedBall_zero_iff.2 (hball z hz)⟩, rfl⟩))
    (fun i z hz h1 ↦ hfB _ _ (by
      rw [hBc]
      exact ⟨z, ⟨⟨hz, h1⟩, mem_closedBall_zero_iff.2 (hball z hz)⟩, rfl⟩))
  obtain ⟨i, hi⟩ := hf0 (h x)
  exact hi (hx i)

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
