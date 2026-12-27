/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Lengths

@[expose] public section

/-! # Centers, Short Paths

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers

/-! ## Homotopy classes in a subset of the plane -/

variable {x y z : ℂ} {U V : Set ℂ}

/-- `γ` and `γ'` are homotopic in `U` with fixed endpoints -/
def HomIn (U : Set ℂ) {x y : ℂ} (γ γ' : Path x y) : Prop := ∃ F : γ.Homotopy γ', ∀ p, F p ∈ U

lemma HomIn.refl {γ : Path x y} (h : ∀ t, γ t ∈ U) : HomIn U γ γ := ⟨Path.Homotopy.refl γ, fun p => h p.2⟩

lemma HomIn.symm {γ γ' : Path x y} (h : HomIn U γ γ') : HomIn U γ' γ := by
  obtain ⟨F, hF⟩ := h
  exact ⟨F.symm, fun p => hF (σ p.1, p.2)⟩

lemma HomIn.trans {γ γ' γ'' : Path x y} (h : HomIn U γ γ') (h' : HomIn U γ' γ'') : HomIn U γ γ'' := by
  obtain ⟨F, hF⟩ := h
  obtain ⟨G, hG⟩ := h'
  refine ⟨F.trans G, fun p => ?_⟩
  rw [Path.Homotopy.trans_apply]
  split_ifs
  exacts [hF _, hG _]

lemma HomIn.mono {γ γ' : Path x y} (h : HomIn U γ γ') (hUV : U ⊆ V) : HomIn V γ γ' := by
  obtain ⟨F, hF⟩ := h
  exact ⟨F, fun p => hUV (hF p)⟩

lemma HomIn.left {γ γ' : Path x y} (h : HomIn U γ γ') (t : I) : γ t ∈ U := by
  obtain ⟨F, hF⟩ := h
  have := hF (0, t)
  rwa [F.apply_zero] at this

lemma HomIn.right {γ γ' : Path x y} (h : HomIn U γ γ') (t : I) : γ' t ∈ U := h.symm.left t

lemma HomIn.hcomp {γ₀ γ₁ : Path x y} {γ₀' γ₁' : Path y z} (h : HomIn U γ₀ γ₁) (h' : HomIn U γ₀' γ₁') :
    HomIn U (γ₀.trans γ₀') (γ₁.trans γ₁') := by
  obtain ⟨F, hF⟩ := h
  obtain ⟨G, hG⟩ := h'
  refine ⟨F.hcomp G, fun p => ?_⟩
  rw [Path.Homotopy.hcomp_apply]
  split_ifs
  exacts [hF _, hG _]

/-- a homotopy from a continuous family of paths with fixed endpoints -/
lemma HomIn.of_family {γ γ' : Path x y} (G : I × I → ℂ) (hG : Continuous G) (h0 : ∀ t, G (0, t) = γ t)
    (h1 : ∀ t, G (1, t) = γ' t) (hx : ∀ s, G (s, 0) = x) (hy : ∀ s, G (s, 1) = y) (hU : ∀ p, G p ∈ U) : HomIn U γ γ' :=
  ⟨{ toFun := G
     continuous_toFun := hG
     map_zero_left := h0
     map_one_left := h1
     prop' := fun s t ht => by
      rcases ht with rfl | rfl
      · simp [hx]
      · simp [hy] }, hU⟩

/-- the image of a homotopy under a map that is continuous on the set in which it lies -/
lemma HomIn.image {γ γ' : Path x y} (h : HomIn U γ γ') {g : ℂ → ℂ} (hg : ContinuousOn g U) (hV : MapsTo g U V) {x' y' : ℂ}
    {δ δ' : Path x' y'} (h1 : ∀ t, δ t = g (γ t)) (h2 : ∀ t, δ' t = g (γ' t)) : HomIn V δ δ' := by
  obtain ⟨F, hF⟩ := h
  refine HomIn.of_family (fun p => g (F p)) (hg.comp_continuous F.continuous hF) (fun t => ?_) (fun t => ?_)
    (fun s => ?_) (fun s => ?_) fun p => hV (hF p)
  · rw [F.apply_zero, h1]; rfl
  · rw [F.apply_one, h2]; rfl
  · rw [F.source, ← γ.source, ← h1, δ.source]
  · rw [F.target, ← γ.target, ← h1, δ.target]

/-- the affine homotopy -/
lemma HomIn.of_segment {γ γ' : Path x y} (h : ∀ t, segment ℝ (γ t) (γ' t) ⊆ U) : HomIn U γ γ' := by
  refine HomIn.of_family (fun p => (1 - (p.1 : ℝ)) • γ p.2 + (p.1 : ℝ) • γ' p.2) (by fun_prop) (fun t => by simp) (fun t => by simp)
    (fun s => by simp only [γ.source, γ'.source, ← add_smul, sub_add_cancel, one_smul])
    (fun s => by simp only [γ.target, γ'.target, ← add_smul, sub_add_cancel, one_smul]) fun p => ?_
  exact h p.2 ⟨1 - p.1, p.1, by linarith [p.1.2.2], p.1.2.1, by ring, rfl⟩

/-! ## Short representatives -/

/-- `γ` is homotopic in `U`, with fixed endpoints, to a rectifiable path of `ρ`-length at most `ℓ`. -/
def Short (U : Set ℂ) (ρ : ℂ → ℝ) {x y : ℂ} (γ : Path x y) (ℓ : ℝ) : Prop :=
  ∃ γ' : Path x y, LocallyLipschitz γ'.extend ∧ HomIn U γ γ' ∧ len ρ γ'.extend 0 1 ≤ ENNReal.ofReal ℓ

variable {ρ : ℂ → ℝ}

lemma Short.congr {γ γ' : Path x y} {ℓ : ℝ} (h : Short U ρ γ ℓ) (h' : HomIn U γ' γ) : Short U ρ γ' ℓ := by
  obtain ⟨δ, h1, h2, h3⟩ := h
  exact ⟨δ, h1, h'.trans h2, h3⟩

lemma Short.mono {γ : Path x y} {ℓ ℓ' : ℝ} (h : Short U ρ γ ℓ) (h' : ℓ ≤ ℓ') : Short U ρ γ ℓ' := by
  obtain ⟨δ, h1, h2, h3⟩ := h
  exact ⟨δ, h1, h2, h3.trans (ENNReal.ofReal_le_ofReal h')⟩

lemma extend_trans (γ : Path x y) (γ' : Path y z) (t : ℝ) :
    (γ.trans γ').extend t = if t ≤ 1 / 2 then γ.extend (2 * t) else γ'.extend (2 * t - 1) := by
  rcases le_or_gt t 0 with h0 | h0
  · rw [Path.extend_of_le_zero _ h0, ite_eq_left (by linarith), Path.extend_of_le_zero _ (by linarith)]
  rcases le_or_gt 1 t with h1 | h1
  · rw [Path.extend_of_one_le _ h1, ite_eq_right (by linarith), Path.extend_of_one_le _ (by linarith)]
  · rw [Path.extend_apply _ ⟨h0.le, h1.le⟩, Path.trans_apply]
    split_ifs with h
    · rw [Path.extend_apply]
    · rw [Path.extend_apply]

lemma locallyLipschitz_trans {γ : Path x y} {γ' : Path y z} (h : LocallyLipschitz γ.extend) (h' : LocallyLipschitz γ'.extend) :
    LocallyLipschitz (γ.trans γ').extend := by
  -- `γ (min (2t) 1) + γ' (max (2t-1) 0) - y`
  have h1 : (γ.trans γ').extend = fun t => γ.extend (2 * t) + γ'.extend (2 * t - 1) - y := by
    funext t
    rw [extend_trans]
    split_ifs with h
    · rw [Path.extend_of_le_zero γ' (by linarith)]; ring
    · rw [Path.extend_of_one_le γ (by linarith)]; ring
  rw [h1]
  have h2 : LocallyLipschitz fun t : ℝ => 2 * t := (contDiff_const.mul contDiff_id : ContDiff ℝ 1 _).locallyLipschitz
  have h3 : LocallyLipschitz fun t : ℝ => 2 * t - 1 :=
    ((contDiff_const.mul contDiff_id).sub contDiff_const : ContDiff ℝ 1 _).locallyLipschitz
  exact ((h.comp h2).add (h'.comp h3)).sub (LocallyLipschitz.const y)

lemma len_affine (ρ : ℂ → ℝ) (γ : ℝ → ℂ) (b c d : ℝ) :
    len ρ (fun t => γ (2 * t + b)) c d = len ρ γ (2 * c + b) (2 * d + b) := by
  unfold len
  have himg : (fun t : ℝ => 2 * t + b) '' Icc c d = Icc (2 * c + b) (2 * d + b) := by
    have h1 := image_affine_Icc' (show (0:ℝ) < 2 by norm_num) b c d
    exact h1
  rw [← himg, lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Icc (f' := fun _ => 2)
    (fun t _ => by simpa using (((hasDerivAt_id t).const_mul 2).add_const b).hasDerivWithinAt)
    (fun s _ t _ h => by simpa using h)]
  refine lintegral_congr fun t => ?_
  have h2 : deriv (fun t => γ (2 * t + b)) t = (2:ℝ) • deriv γ (2 * t + b) := by
    have h3 := deriv_comp_mul_left (2:ℝ) (fun s => γ (s + b)) t
    rw [h3, deriv_comp_add_const]
  rw [h2, eNorm_smul, abs_two]
  have : ‖(2:ℝ)‖ₑ = ENNReal.ofReal 2 := by rw [← ofReal_norm]; norm_num
  rw [this]; ring

lemma len_trans (ρ : ℂ → ℝ) (γ : Path x y) (γ' : Path y z) :
    len ρ (γ.trans γ').extend 0 1 ≤ len ρ γ.extend 0 1 + len ρ γ'.extend 0 1 := by
  refine (len_split ρ _ (b := 1 / 2) (by norm_num) (by norm_num)).trans (add_le_add (le_of_eq ?_) (le_of_eq ?_))
  · have h1 := len_affine ρ γ.extend 0 0 (1 / 2)
    norm_num at h1
    rw [← h1]
    unfold len
    rw [← setLIntegral_congr (Ioo_ae_eq_Icc (a := (0:ℝ)) (b := 1 / 2)), ← setLIntegral_congr (Ioo_ae_eq_Icc (a := (0:ℝ)) (b := 1 / 2))]
    refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    have h2 : (γ.trans γ').extend =ᶠ[𝓝 t] fun t => γ.extend (2 * t) := by
      filter_upwards [isOpen_Ioo.mem_nhds ht] with s hs
      rw [extend_trans, ite_eq_left (by have := hs.2; norm_num at this ⊢; linarith)]
    simp only [h2.deriv_eq, h2.eq_of_nhds]
  · have h1 := len_affine ρ γ'.extend (-1) (1 / 2) 1
    norm_num at h1
    rw [← h1]
    unfold len
    rw [← setLIntegral_congr (Ioo_ae_eq_Icc (a := (1 / 2:ℝ)) (b := 1)), ← setLIntegral_congr (Ioo_ae_eq_Icc (a := (1 / 2:ℝ)) (b := 1))]
    refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    have h2 : (γ.trans γ').extend =ᶠ[𝓝 t] fun t => γ'.extend (2 * t + -1) := by
      filter_upwards [isOpen_Ioo.mem_nhds ht] with s hs
      rw [extend_trans, ite_eq_right (by have := hs.1; norm_num at this ⊢; linarith), sub_eq_add_neg]
    simp only [h2.deriv_eq, h2.eq_of_nhds]

lemma Short.trans {γ : Path x y} {γ' : Path y z} {ℓ ℓ' : ℝ} (h : Short U ρ γ ℓ) (h' : Short U ρ γ' ℓ') (hℓ : 0 ≤ ℓ) (hℓ' : 0 ≤ ℓ') :
    Short U ρ (γ.trans γ') (ℓ + ℓ') := by
  obtain ⟨δ, h1, h2, h3⟩ := h
  obtain ⟨δ', h1', h2', h3'⟩ := h'
  refine ⟨δ.trans δ', locallyLipschitz_trans h1 h1', h2.hcomp h2', (len_trans ρ δ δ').trans ?_⟩
  rw [ENNReal.ofReal_add hℓ hℓ']
  exact add_le_add h3 h3'

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
variable {x y z : ℂ} {U V : Set ℂ} {ρ : ℂ → ℝ}

/-- `0` before `a`, `1` after `b`, affine between -/
noncomputable def ramp (a b t : ℝ) : ℝ := max 0 (min 1 ((t - a) / (b - a)))

lemma ramp_lip (a b : ℝ) : LocallyLipschitz (ramp a b) := by
  have h : LocallyLipschitz fun t : ℝ => (t - a) / (b - a) :=
    ((contDiff_id.sub contDiff_const).div_const _ : ContDiff ℝ 1 _).locallyLipschitz
  exact (h.const_min 1).const_max 0

lemma ramp_mem (a b t : ℝ) : ramp a b t ∈ Icc (0:ℝ) 1 := ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

lemma ramp_before {a b t : ℝ} (hab : a ≤ b) (h : t ≤ a) : ramp a b t = 0 := by
  rw [ramp, max_eq_left]
  exact (min_le_right _ _).trans (div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith))

lemma ramp_after {a b t : ℝ} (hab : a < b) (h : b ≤ t) : ramp a b t = 1 := by
  rw [ramp, min_eq_left, max_eq_right zero_le_one]
  rw [one_le_div (by linarith)]; linarith

lemma ramp_mid {a b t : ℝ} (hab : a < b) (h : t ∈ Icc a b) : ramp a b t = (t - a) / (b - a) := by
  have h1 : 0 < b - a := by linarith
  rw [ramp, min_eq_right, max_eq_right]
  · exact div_nonneg (by linarith [h.1]) h1.le
  · rw [div_le_one h1]; linarith [h.2]

/-- the polygon through the points `g (t 0), …, g (t N)` -/
noncomputable def poly (g : ℝ → ℂ) (t : ℕ → ℝ) (N : ℕ) (s : ℝ) : ℂ :=
  g (t 0) + ∑ i ∈ Finset.range N, ((ramp (t i) (t (i + 1)) s : ℝ) : ℂ) * (g (t (i + 1)) - g (t i))

lemma poly_lip (g : ℝ → ℂ) (t : ℕ → ℝ) (N : ℕ) : LocallyLipschitz (poly g t N) := by
  induction N with
  | zero =>
    have h1 : poly g t 0 = fun _ => g (t 0) := by funext s; simp [poly]
    rw [h1]; exact LocallyLipschitz.const _
  | succ N ih =>
    have h1 : poly g t (N + 1) = fun s => poly g t N s + ((ramp (t N) (t (N + 1)) s : ℝ) : ℂ) * (g (t (N + 1)) - g (t N)) := by
      funext s; simp only [poly, Finset.sum_range_succ, add_assoc]
    rw [h1]
    have h2 : LocallyLipschitz fun r : ℝ => (r : ℂ) * (g (t (N + 1)) - g (t N)) :=
      (Complex.ofRealCLM.contDiff.mul contDiff_const : ContDiff ℝ 1 _).locallyLipschitz
    exact ih.add (h2.comp (ramp_lip _ _))

lemma poly_eq (g : ℝ → ℂ) {t : ℕ → ℝ} (ht : Monotone t) {N j : ℕ} (hj : j < N) {s : ℝ} (hs : s ∈ Icc (t j) (t (j + 1))) :
    poly g t N s = g (t j) + ((ramp (t j) (t (j + 1)) s : ℝ) : ℂ) * (g (t (j + 1)) - g (t j)) := by
  have h1 : ∀ m ≤ j, g (t 0) + ∑ i ∈ Finset.range m, ((ramp (t i) (t (i + 1)) s : ℝ) : ℂ) * (g (t (i + 1)) - g (t i)) = g (t m) := by
    intro m hm
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ, ← add_assoc, ih (by omega)]
      rcases (ht (Nat.le_succ m)).eq_or_lt with h2 | h2
      · rw [← h2]; ring
      · rw [ramp_after h2 ((ht hm).trans hs.1)]; push_cast; ring
  have h2 : ∀ m, j + 1 ≤ m → g (t 0) + ∑ i ∈ Finset.range m, ((ramp (t i) (t (i + 1)) s : ℝ) : ℂ) * (g (t (i + 1)) - g (t i)) =
      g (t j) + ((ramp (t j) (t (j + 1)) s : ℝ) : ℂ) * (g (t (j + 1)) - g (t j)) := by
    intro m hm
    induction m, hm using Nat.le_induction with
    | base => rw [Finset.sum_range_succ, ← add_assoc, h1 j le_rfl]
    | succ m hm ih =>
      rw [Finset.sum_range_succ, ← add_assoc, ih, ramp_before (ht (Nat.le_succ m)) (hs.2.trans (ht hm))]
      push_cast; ring
  exact h2 N hj

lemma len_poly_piece {g : ℝ → ℂ} {t : ℕ → ℝ} (ht : Monotone t) {N j : ℕ} (hj : j < N) {M : ℝ} (hM : 0 ≤ M)
    (h : ∀ w ∈ segment ℝ (g (t j)) (g (t (j + 1))), ρ w ≤ M) :
    len ρ (poly g t N) (t j) (t (j + 1)) ≤ ENNReal.ofReal (M * ‖g (t (j + 1)) - g (t j)‖) := by
  rcases (ht (Nat.le_succ j)).eq_or_lt with h2 | h2
  · rw [← h2, len, Icc_self, setLIntegral_measure_zero _ _ (by simp)]; exact zero_le
  have h0 : 0 < t (j + 1) - t j := by linarith
  set Δ := g (t (j + 1)) - g (t j)
  have h3 : ∀ s ∈ Ioo (t j) (t (j + 1)), ENNReal.ofReal (ρ (poly g t N s)) * ‖deriv (poly g t N) s‖ₑ ≤
      ENNReal.ofReal (M * (‖Δ‖ / (t (j + 1) - t j))) := fun s hs => by
    have h4 : HasDerivAt (poly g t N) (((1 / (t (j + 1) - t j) : ℝ) : ℂ) * Δ) s := by
      have h5 : HasDerivAt (fun s : ℝ => g (t j) + (((s - t j) / (t (j + 1) - t j) : ℝ) : ℂ) * Δ)
          (((1 / (t (j + 1) - t j) : ℝ) : ℂ) * Δ) s :=
        ((((hasDerivAt_id s).sub_const _).div_const _).ofReal_comp.mul_const Δ).const_add _
      refine h5.congr_of_eventuallyEq ?_
      filter_upwards [isOpen_Ioo.mem_nhds hs] with r hr
      rw [poly_eq g ht hj (Ioo_subset_Icc_self hr), ramp_mid h2 (Ioo_subset_Icc_self hr)]
    rw [h4.deriv, ENNReal.ofReal_mul hM]
    refine mul_le_mul' (ENNReal.ofReal_le_ofReal (h _ ?_)) (le_of_eq ?_)
    · rw [poly_eq g ht hj (Ioo_subset_Icc_self hs)]
      obtain ⟨h6, h7⟩ := ramp_mem (t j) (t (j + 1)) s
      refine ⟨1 - ramp (t j) (t (j + 1)) s, ramp (t j) (t (j + 1)) s, by linarith, h6, by ring, ?_⟩
      simp only [real_smul]; push_cast; ring
    · rw [← ofReal_norm, norm_mul, norm_real, Real.norm_of_nonneg (by positivity)]; congr 1; ring
  unfold len
  rw [← setLIntegral_congr (Ioo_ae_eq_Icc (a := t j) (b := t (j + 1)))]
  refine (setLIntegral_mono_ae' measurableSet_Ioo (Eventually.of_forall h3)).trans ?_
  rw [setLIntegral_const, Real.volume_Ioo, ← ENNReal.ofReal_mul (by positivity)]
  exact ENNReal.ofReal_le_ofReal (le_of_eq (by field_simp))

lemma len_sum (ρ : ℂ → ℝ) (γ : ℝ → ℂ) {t : ℕ → ℝ} (ht : Monotone t) (N : ℕ) :
    len ρ γ (t 0) (t N) ≤ ∑ i ∈ Finset.range N, len ρ γ (t i) (t (i + 1)) := by
  induction N with
  | zero => rw [len, Icc_self, setLIntegral_measure_zero _ _ (by simp)]; exact zero_le
  | succ N ih =>
    rw [Finset.sum_range_succ]
    exact (len_split ρ γ (ht (Nat.zero_le N)) (ht (Nat.le_succ N))).trans (add_le_add_left ih _)

/-- a time between `0` and `1` lies in one of the intervals of the partition -/
lemma exists_piece {t : ℕ → ℝ} {N : ℕ} (h0 : t 0 = 0) (h1 : t N = 1) {s : ℝ} (hs : s ∈ Icc (0:ℝ) 1) (hN : 0 < N) :
    ∃ j < N, s ∈ Icc (t j) (t (j + 1)) := by
  by_contra! hcon
  have h2 : ∀ j ≤ N, t j ≤ s := fun j hj => by
    induction j with
    | zero => rw [h0]; exact hs.1
    | succ j ih =>
      by_contra h3
      exact hcon j (by omega) ⟨ih (by omega), (not_le.1 h3).le⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hN.ne'
  exact hcon m (by omega) ⟨h2 m (by omega), by rw [h1]; exact hs.2⟩

/-- **Replacement by a polygon.** A path that runs through `N` disks of `U`, with `ρ ≤ M / radius` on each, is homotopic in `U`
to a path of `ρ`-length at most `2 M N`. -/
lemma short_of_balls (γ : Path x y) {t : ℕ → ℝ} {N : ℕ} (ht : Monotone t) (h0 : t 0 = 0) (h1 : t N = 1) {c : ℕ → ℂ} {r : ℕ → ℝ}
    {M : ℝ} (hM : 0 ≤ M) (hU : ∀ i < N, ball (c i) (r i) ⊆ U) (hρ : ∀ i < N, ∀ w ∈ ball (c i) (r i), ρ w ≤ M / r i)
    (hγ : ∀ i < N, ∀ s ∈ Icc (t i) (t (i + 1)), γ.extend s ∈ ball (c i) (r i)) : Short U ρ γ (2 * M * N) := by
  have hN : 0 < N := Nat.pos_of_ne_zero fun h => by rw [h, h0] at h1; exact zero_ne_one h1
  set g := γ.extend with hg
  have hp0 : poly g t N 0 = x := by
    rw [poly_eq g ht hN ⟨h0.le, h0 ▸ ht (Nat.zero_le _)⟩, ramp_before (ht (Nat.zero_le _)) h0.ge, h0, hg, γ.extend_zero]
    push_cast; ring
  have hseg : ∀ s ∈ Icc (0:ℝ) 1, ∃ j < N, s ∈ Icc (t j) (t (j + 1)) ∧ poly g t N s ∈ segment ℝ (g (t j)) (g (t (j + 1))) := fun s hs => by
    obtain ⟨j, hj, hs'⟩ := exists_piece h0 h1 hs hN
    refine ⟨j, hj, hs', ?_⟩
    rw [poly_eq g ht hj hs']
    obtain ⟨h6, h7⟩ := ramp_mem (t j) (t (j + 1)) s
    refine ⟨1 - ramp (t j) (t (j + 1)) s, ramp (t j) (t (j + 1)) s, by linarith, h6, by ring, ?_⟩
    simp only [real_smul]; push_cast; ring
  have hball : ∀ j < N, segment ℝ (g (t j)) (g (t (j + 1))) ⊆ ball (c j) (r j) := fun j hj =>
    (convex_ball _ _).segment_subset (hγ j hj _ ⟨le_rfl, ht (Nat.le_succ j)⟩) (hγ j hj _ ⟨ht (Nat.le_succ j), le_rfl⟩)
  have hp1 : poly g t N 1 = y := by
    have h2 : ∀ m, g (t 0) + ∑ i ∈ Finset.range m, (g (t (i + 1)) - g (t i)) = g (t m) := fun m => by
      rw [Finset.sum_range_sub (fun i => g (t i))]; ring
    have h3 : poly g t N 1 = g (t N) := by
      rw [← h2 N, poly]; congr 1
      refine Finset.sum_congr rfl fun i hi => ?_
      rcases (ht (Nat.le_succ i)).eq_or_lt with h4 | h4
      · rw [← h4]; ring
      · rw [ramp_after h4 (by rw [← h1]; exact ht (by have := Finset.mem_range.1 hi; omega))]; push_cast; ring
    rw [h3, h1, hg, γ.extend_one]
  have hc : Continuous (poly g t N) := (poly_lip g t N).continuous
  let p : Path x y := ⟨⟨fun s => poly g t N s, by fun_prop⟩, by simpa using hp0, by simpa using hp1⟩
  have hpe : ∀ s ∈ Icc (0:ℝ) 1, p.extend s = poly g t N s := fun s hs => by rw [Path.extend_apply _ hs]; rfl
  refine ⟨p, ?_, HomIn.of_segment fun s => ?_, ?_⟩
  · have h2 : p.extend = fun s => poly g t N (max 0 (min 1 s)) := by
      funext s
      have h3 : max 0 (min 1 s) ∈ Icc (0:ℝ) 1 := ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
      rcases le_or_gt s 0 with h4 | h4
      · rw [p.extend_of_le_zero h4, min_eq_right (by linarith), max_eq_left h4, hp0]
      rcases le_or_gt 1 s with h5 | h5
      · rw [p.extend_of_one_le h5, min_eq_left h5, max_eq_right zero_le_one, hp1]
      · rw [min_eq_right h5.le, max_eq_right h4.le, hpe _ ⟨h4.le, h5.le⟩]
    rw [h2]
    exact (poly_lip g t N).comp ((LocallyLipschitz.id.const_min 1).const_max 0)
  · obtain ⟨j, hj, hs, h2⟩ := hseg s s.2
    have h3 : γ s = g s := by rw [hg, Path.extend_apply _ s.2]
    rw [h3]
    exact ((convex_ball _ _).segment_subset (hγ j hj s hs) (hball j hj h2)).trans (hU j hj)
  · have h2 : len ρ p.extend 0 1 = len ρ (poly g t N) (t 0) (t N) := by
      rw [h0, h1]
      unfold len
      rw [← setLIntegral_congr (Ioo_ae_eq_Icc (a := (0:ℝ)) (b := 1)), ← setLIntegral_congr (Ioo_ae_eq_Icc (a := (0:ℝ)) (b := 1))]
      refine setLIntegral_congr_fun measurableSet_Ioo fun s hs => ?_
      have h3 : p.extend =ᶠ[𝓝 s] poly g t N := by
        filter_upwards [isOpen_Ioo.mem_nhds hs] with r hr using hpe r (Ioo_subset_Icc_self hr)
      simp only [h3.deriv_eq, h3.eq_of_nhds]
    rw [h2]
    refine (len_sum ρ _ ht N).trans ?_
    have h3 : ∀ i ∈ Finset.range N, len ρ (poly g t N) (t i) (t (i + 1)) ≤ ENNReal.ofReal (2 * M) := fun i hi => by
      have hi' := Finset.mem_range.1 hi
      have h4 := hγ i hi' _ ⟨le_rfl, ht (Nat.le_succ i)⟩
      have h5 := hγ i hi' _ ⟨ht (Nat.le_succ i), le_rfl⟩
      have hr : 0 < r i := nonempty_ball.1 ⟨_, h4⟩
      refine (len_poly_piece ht hi' (M := M / r i) (by positivity) fun w hw => hρ i hi' w (hball i hi' hw)).trans
        (ENNReal.ofReal_le_ofReal ?_)
      have h6 : ‖g (t (i + 1)) - g (t i)‖ ≤ 2 * r i := by
        rw [← dist_eq_norm]
        have := dist_triangle_right (g (t (i + 1))) (g (t i)) (c i)
        rw [mem_ball] at h4 h5; linarith
      calc M / r i * ‖g (t (i + 1)) - g (t i)‖ ≤ M / r i * (2 * r i) := by gcongr
        _ = 2 * M := by field_simp
    refine (Finset.sum_le_sum h3).trans (le_of_eq ?_)
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity)]
    congr 1; ring

end MLC.Centers
end
