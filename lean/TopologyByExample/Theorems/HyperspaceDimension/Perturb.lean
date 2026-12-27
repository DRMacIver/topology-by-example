/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Masks
public import TopologyByExample.Theorems.HyperspaceDimension.Separation
import Mathlib.Tactic.TypeStar

/-!
# From disjoint separators to extension into the punctured plane

Separate opposite thresholds of the real and imaginary parts. Near
the prescribed closed set, one of the two coordinates of the resulting
function has the same strict sign as the original coordinate. Interpolation
therefore preserves the omission of zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X]

private theorem interpolate_ne {δ : ℝ} (hd : 0 < δ) {a : X → ℝ}
    {u : C(X, ℝ)} (hu : Sides {x | a x ≤ -δ} {x | δ ≤ a x} u) {x : X}
    (hx : δ < |a x|) {t : ℝ} (ht : 0 < t) (ht' : t ≤ 1) :
    t * a x + (1 - t) * u x ≠ 0 := by
  rcases lt_abs.mp hx with h | h
  · rw [hu.2 x h.le]
    exact (add_pos_of_pos_of_nonneg (mul_pos ht (hd.trans h))
      (mul_nonneg (sub_nonneg.mpr ht') zero_le_one)).ne'
  · have he := lt_neg.mp h
    rw [hu.1 x he.le]
    exact (add_neg_of_neg_of_nonpos (mul_neg_of_pos_of_neg ht (he.trans (neg_neg_of_pos hd)))
      (mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr ht') (neg_nonpos.mpr zero_le_one))).ne

/-- The two-pair separation property implies the extension property
for maps into the punctured plane. -/
theorem PairSeparation.avoidsZero [CompactSpace X] [T2Space X]
    (h : PairSeparation X) : AvoidsZero X := by
  intro A g ha hg
  rcases A.eq_empty_or_nonempty with rfl | hn
  · exact ⟨1, fun _ ↦ one_ne_zero, eqOn_empty _ _⟩
  let a : C(X, ℝ) := ⟨fun x ↦ (g x).re, Complex.continuous_re.comp g.continuous⟩
  let b : C(X, ℝ) := ⟨fun x ↦ (g x).im, Complex.continuous_im.comp g.continuous⟩
  let d (x : X) := max |a x| |b x|
  have hd : Continuous d := a.continuous.abs.max b.continuous.abs
  obtain ⟨p, hp, hmin⟩ := ha.isCompact.exists_isMinOn hn hd.continuousOn
  have hp' : 0 < d p := by
    by_contra! he
    obtain ⟨e, e'⟩ := max_le_iff.mp he
    exact hg p hp (Complex.ext (abs_nonpos_iff.mp e) (abs_nonpos_iff.mp e'))
  let δ := d p / 2
  have hδ : 0 < δ := half_pos hp'
  have dis (c : C(X, ℝ)) : Disjoint {x | c x ≤ -δ} {x | δ ≤ c x} :=
    disjoint_left.mpr fun _ hl hr ↦ (neg_lt_self hδ).not_ge (le_trans hr hl)
  obtain ⟨u, v, hu, hv, he⟩ := h _ _ _ _
    (isClosed_le a.continuous continuous_const) (isClosed_le continuous_const a.continuous)
    (isClosed_le b.continuous continuous_const) (isClosed_le continuous_const b.continuous)
    (dis a) (dis b)
  have hdis : Disjoint {x | d x ≤ δ} A :=
    disjoint_left.mpr fun _ hl hr ↦ (half_lt_self hp').not_ge (le_trans (hmin hr) hl)
  obtain ⟨t, ht, ht', hb⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_le hd continuous_const) ha hdis
  let f := combine (t * a + (1 - t) * u) (t * b + (1 - t) * v)
  refine ⟨f, ?_, ?_⟩
  · intro x hx
    have h₁ : t x * a x + (1 - t x) * u x = 0 := congrArg Complex.re hx
    have h₂ : t x * b x + (1 - t x) * v x = 0 := congrArg Complex.im hx
    by_cases hz : t x = 0
    · simp only [hz, zero_mul, sub_zero, one_mul, zero_add] at h₁ h₂
      exact he x h₁ h₂
    have hs : δ < d x := lt_of_not_ge fun e ↦ hz (ht e)
    rcases lt_max_iff.mp hs with hm | hm
    · exact interpolate_ne hδ hu hm (lt_of_le_of_ne (hb x).1 (Ne.symm hz)) (hb x).2 h₁
    · exact interpolate_ne hδ hv hm (lt_of_le_of_ne (hb x).1 (Ne.symm hz)) (hb x).2 h₂
  · intro x hx
    have htx : t x = 1 := ht' hx
    apply Complex.ext
    · change t x * a x + (1 - t x) * u x = a x
      simp [htx]
    · change t x * b x + (1 - t x) * v x = b x
      simp [htx]

end TopologyByExample.HyperspaceDimension
