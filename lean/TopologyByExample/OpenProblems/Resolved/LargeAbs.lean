/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.Lattice
public import Mathlib.Topology.ContinuousMap.Ordered
public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Analysis.Normed.Order.Lattice

/-!
# The absolute value of a functional on a space of continuous functions

For a bounded functional φ on the space of continuous real functions on a compact space, the number
|φ|(f) is the supremum of φ(h) over all h with |h| ≤ f. It is additive in f ≥ 0, so it extends to a
positive linear functional.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K] [CompactSpace K]

/-- The supremum of the values of a functional on the functions h with |h| ≤ f. -/
noncomputable def absVal (φ : C(K, ℝ) →L[ℝ] ℝ) (f : C(K, ℝ)) : ℝ :=
  sSup {r | ∃ h : C(K, ℝ), (∀ x, |h x| ≤ f x) ∧ φ h = r}

theorem norm_le_of_abs_le {h f : C(K, ℝ)} (H : ∀ x, |h x| ≤ f x) : ‖h‖ ≤ ‖f‖ :=
  (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x =>
    (H x).trans ((le_abs_self _).trans (f.norm_coe_le_norm x))

variable (φ : C(K, ℝ) →L[ℝ] ℝ)

theorem bddAbove_absVal (f : C(K, ℝ)) :
    BddAbove {r | ∃ h : C(K, ℝ), (∀ x, |h x| ≤ f x) ∧ φ h = r} := by
  refine ⟨‖φ‖ * ‖f‖, ?_⟩
  rintro _ ⟨h, H, rfl⟩
  exact (le_abs_self _).trans ((φ.le_opNorm h).trans
    (mul_le_mul_of_nonneg_left (norm_le_of_abs_le H) (norm_nonneg _)))

variable {φ}

theorem le_absVal {h f : C(K, ℝ)} (H : ∀ x, |h x| ≤ f x) : φ h ≤ absVal φ f :=
  le_csSup (bddAbove_absVal φ f) ⟨h, H, rfl⟩

theorem abs_le_absVal {h f : C(K, ℝ)} (H : ∀ x, |h x| ≤ f x) : |φ h| ≤ absVal φ f := by
  refine abs_le'.mpr ⟨le_absVal H, ?_⟩
  rw [← map_neg]
  exact le_absVal fun x => by simpa using H x

omit [CompactSpace K] in
theorem absVal_le {f : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) {c : ℝ}
    (H : ∀ h : C(K, ℝ), (∀ x, |h x| ≤ f x) → φ h ≤ c) : absVal φ f ≤ c := by
  refine csSup_le ⟨_, 0, fun x => by simpa using hf x, rfl⟩ ?_
  rintro _ ⟨h, h1, rfl⟩
  exact H h h1

theorem absVal_nonneg {f : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) : 0 ≤ absVal φ f := by
  simpa using le_absVal (φ := φ) (h := 0) (f := f) fun x => by simpa using hf x

theorem absVal_mono {f f' : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) (h : ∀ x, f x ≤ f' x) :
    absVal φ f ≤ absVal φ f' :=
  absVal_le hf fun _ H => le_absVal fun x => (H x).trans (h x)

theorem absVal_add {f f' : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) (hf' : ∀ x, 0 ≤ f' x) :
    absVal φ (f + f') = absVal φ f + absVal φ f' := by
  refine le_antisymm (absVal_le (fun x => add_nonneg (hf x) (hf' x)) fun h H => ?_) ?_
  · let h₁ : C(K, ℝ) := ⟨fun x => max (-f x) (min (f x) (h x)), by fun_prop⟩
    have h₂ : h = h₁ + (h - h₁) := by abel
    rw [h₂, map_add]
    refine add_le_add (le_absVal fun x => ?_) (le_absVal fun x => ?_)
    · have := hf x
      exact abs_le.mpr ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
    · have h3 := hf x
      have h4 := hf' x
      have h5 := abs_le.mp (H x)
      simp only [ContinuousMap.add_apply] at h5
      change |h x - max (-f x) (min (f x) (h x))| ≤ f' x
      rw [abs_le]
      rcases le_total (f x) (h x) with h6 | h6 <;>
      rcases le_total (-f x) (h x) with h7 | h7 <;>
      simp only [h6, min_eq_left, min_eq_right, h7, max_eq_left, max_eq_right,
        max_eq_right (show -f x ≤ f x by linarith)] <;> constructor <;> linarith
  · rw [← le_sub_iff_add_le]
    refine absVal_le hf fun h H => ?_
    rw [le_sub_iff_add_le, ← le_sub_iff_add_le']
    refine absVal_le hf' fun h' H' => ?_
    rw [le_sub_iff_add_le', ← map_add]
    exact le_absVal fun x => (abs_add_le _ _).trans (add_le_add (H x) (H' x))

theorem absVal_smul {f : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) {c : ℝ} (hc : 0 ≤ c) :
    absVal φ (c • f) = c * absVal φ f := by
  rcases hc.eq_or_lt with rfl | hc
  · rw [zero_smul, zero_mul]
    refine le_antisymm (absVal_le (fun _ => le_rfl) fun h H => ?_) (absVal_nonneg fun _ => le_rfl)
    have : h = 0 := ContinuousMap.ext fun x => abs_nonpos_iff.mp (H x)
    rw [this, map_zero]
  have key {c : ℝ} (hc : 0 < c) {f : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) :
      absVal φ (c • f) ≤ c * absVal φ f := by
    refine absVal_le (fun x => mul_nonneg hc.le (hf x)) fun h H => ?_
    have h1 : h = c • (c⁻¹ • h) := by rw [smul_smul, mul_inv_cancel₀ hc.ne', one_smul]
    rw [h1, map_smul, smul_eq_mul]
    refine mul_le_mul_of_nonneg_left (le_absVal fun x => ?_) hc.le
    have h2 : |h x| ≤ c * f x := H x
    rw [ContinuousMap.smul_apply, smul_eq_mul, abs_mul, abs_of_pos (inv_pos.mpr hc)]
    rwa [inv_mul_le_iff₀ hc]
  refine le_antisymm (key hc hf) ?_
  have h1 := key (inv_pos.mpr hc) (f := c • f) fun x => mul_nonneg hc.le (hf x)
  rwa [smul_smul, inv_mul_cancel₀ hc.ne', one_smul, le_inv_mul_iff₀ hc] at h1

theorem absVal_le_norm {f : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) : absVal φ f ≤ ‖φ‖ * ‖f‖ :=
  absVal_le hf fun h H => (le_abs_self _).trans ((φ.le_opNorm h).trans
    (mul_le_mul_of_nonneg_left (norm_le_of_abs_le H) (norm_nonneg _)))

/-- The difference of the values at the positive and at the negative part. -/
theorem absVal_sub_eq {f a b : C(K, ℝ)} (ha : ∀ x, 0 ≤ a x) (hb : ∀ x, 0 ≤ b x) (h : f = a - b) :
    absVal φ f⁺ - absVal φ f⁻ = absVal φ a - absVal φ b := by
  have h1 : f⁺ + b = a + f⁻ := by
    have := posPart_sub_negPart f
    rw [sub_eq_iff_eq_add] at this
    rw [this, h]
    abel
  have hp (x : K) : 0 ≤ f⁺ x := by
    have : 0 ≤ f⁺ := posPart_nonneg f
    exact this x
  have hn (x : K) : 0 ≤ f⁻ x := by
    have : 0 ≤ f⁻ := negPart_nonneg f
    exact this x
  have h2 := congrArg (absVal φ) h1
  rw [absVal_add hp hb, absVal_add ha hn] at h2
  linarith

variable (φ) in
/-- The absolute value of a functional. -/
noncomputable def absLin : C(K, ℝ) →ₗ[ℝ] ℝ where
  toFun f := absVal φ f⁺ - absVal φ f⁻
  map_add' f g := by
    have hp (f : C(K, ℝ)) (x : K) : 0 ≤ f⁺ x := (posPart_nonneg f : 0 ≤ f⁺) x
    have hn (f : C(K, ℝ)) (x : K) : 0 ≤ f⁻ x := (negPart_nonneg f : 0 ≤ f⁻) x
    rw [absVal_sub_eq (a := f⁺ + g⁺) (b := f⁻ + g⁻) (fun x => add_nonneg (hp f x) (hp g x))
      (fun x => add_nonneg (hn f x) (hn g x)), absVal_add (hp f) (hp g), absVal_add (hn f) (hn g)]
    · ring
    · nth_rw 1 [← posPart_sub_negPart f, ← posPart_sub_negPart g]
      abel
  map_smul' c f := by
    have hp (f : C(K, ℝ)) (x : K) : 0 ≤ f⁺ x := (posPart_nonneg f : 0 ≤ f⁺) x
    have hn (f : C(K, ℝ)) (x : K) : 0 ≤ f⁻ x := (negPart_nonneg f : 0 ≤ f⁻) x
    rcases le_total 0 c with hc | hc
    · rw [absVal_sub_eq (a := c • f⁺) (b := c • f⁻) (fun x => mul_nonneg hc (hp f x))
        (fun x => mul_nonneg hc (hn f x)), absVal_smul (hp f) hc, absVal_smul (hn f) hc]
      · simp only [RingHom.id_apply, smul_eq_mul]
        ring
      · nth_rw 1 [← posPart_sub_negPart f]
        rw [smul_sub]
    · have hc : 0 ≤ -c := neg_nonneg.mpr hc
      rw [absVal_sub_eq (a := (-c) • f⁻) (b := (-c) • f⁺) (fun x => mul_nonneg hc (hn f x))
        (fun x => mul_nonneg hc (hp f x)), absVal_smul (hp f) hc, absVal_smul (hn f) hc]
      · simp only [RingHom.id_apply, smul_eq_mul]
        ring
      · nth_rw 1 [← posPart_sub_negPart f]
        rw [smul_sub, neg_smul, neg_smul]
        abel

theorem absLin_eq {f : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) : absLin φ f = absVal φ f := by
  have h := absVal_sub_eq (φ := φ) (f := f) (a := f) (b := 0) hf (fun _ => le_rfl) (sub_zero f).symm
  have h0 : absVal φ 0 = 0 := by
    have := absVal_smul (φ := φ) (f := 0) (fun _ => le_rfl) (c := 0) le_rfl
    simpa using this
  change absVal φ f⁺ - absVal φ f⁻ = _
  rw [h, h0, sub_zero]

theorem absLin_nonneg {f : C(K, ℝ)} (hf : ∀ x, 0 ≤ f x) : 0 ≤ absLin φ f :=
  (absVal_nonneg hf).trans_eq (absLin_eq hf).symm

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
