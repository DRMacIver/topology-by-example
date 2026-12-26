/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ElevenCircle.Diamond
public import TopologyByExample.Slices.FiniteT0.BundlePart11

/-!
# Barycentric coordinates for the circle on two minima and two maxima

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.ElevenCircle

open Set Topology McCord McCord.Realization Pi1Cert.Examples

private abbrev P := circle4Code.Space

private def a : P := ⟨0, by decide⟩
private def b : P := ⟨1, by decide⟩
private def c : P := ⟨2, by decide⟩
private def d : P := ⟨3, by decide⟩

private theorem sum_vertices (w : P → ℝ) :
    ∑ i, w i = w a + w b + w c + w d := by
  have h : (Finset.univ : Finset P) = {a, b, c, d} := by decide +kernel
  rw [h, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_insert (by decide), Finset.sum_singleton]
  ring

private def toPlane (w : Realization P) : ℂ :=
  ⟨w.weight a - w.weight b, w.weight c - w.weight d⟩

private theorem disjoint_weights (w : Realization P) (i j : P) (h : ¬(i ≤ j ∨ j ≤ i)) :
    |w.weight i - w.weight j| = w.weight i + w.weight j := by
  by_cases hi : 0 < w.weight i
  · have hj := le_antisymm (le_of_not_gt fun hj ↦ h (w.weight_comparable hi hj))
      (w.weight_nonneg j)
    simp [hj, abs_of_pos hi]
  · have he := le_antisymm (not_lt.mp hi) (w.weight_nonneg i)
    simp [he, abs_of_nonneg (w.weight_nonneg j)]

private def project (w : Realization P) : Diamond :=
  ⟨toPlane w, by
    change |w.weight a - w.weight b| + |w.weight c - w.weight d| = 1
    rw [disjoint_weights w a b (by decide), disjoint_weights w c d (by decide),
      ← add_assoc, ← sum_vertices, w.sum_weight]⟩

private theorem continuous_project : Continuous project := by
  have hx := (continuous_weight a).sub (continuous_weight b)
  have hy := (continuous_weight c).sub (continuous_weight d)
  have h : Continuous toPlane := by
    convert (Complex.continuous_ofReal.comp hx).add
      ((Complex.continuous_ofReal.comp hy).mul
        (continuous_const : Continuous (fun _ : Realization P ↦ Complex.I))) using 1
    funext w
    apply Complex.ext <;> simp [toPlane]
  exact h.subtype_mk _

private theorem injective_project : Function.Injective project := by
  intro w v h
  have hr : w.weight a - w.weight b = v.weight a - v.weight b :=
    congrArg (fun z : Diamond ↦ z.val.re) h
  have hi : w.weight c - w.weight d = v.weight c - v.weight d :=
    congrArg (fun z : Diamond ↦ z.val.im) h
  have h₁ := congrArg abs hr
  have h₂ := congrArg abs hi
  rw [disjoint_weights w a b (by decide), disjoint_weights v a b (by decide)] at h₁
  rw [disjoint_weights w c d (by decide), disjoint_weights v c d (by decide)] at h₂
  apply Subtype.ext
  funext i
  change w.weight i = v.weight i
  rcases (show ∀ i : P, i = a ∨ i = b ∨ i = c ∨ i = d by decide +kernel) i with
    rfl | rfl | rfl | rfl <;> linarith

private def part (z : ℂ) (i : P) : ℝ :=
  if i = a then max z.re 0 else if i = b then max (-z.re) 0
  else if i = c then max z.im 0 else max (-z.im) 0

private theorem part_eq (z : ℂ) :
    part z a = max z.re 0 ∧ part z b = max (-z.re) 0 ∧
      part z c = max z.im 0 ∧ part z d = max (-z.im) 0 := by
  simp [part, show b ≠ a by decide, show c ≠ a by decide, show c ≠ b by decide,
    show d ≠ a by decide, show d ≠ b by decide, show d ≠ c by decide]

private theorem max_add_max (x : ℝ) : max x 0 + max (-x) 0 = |x| := by
  rcases le_total 0 x with h | h
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), add_zero, abs_of_nonneg h]
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_add, abs_of_nonpos h]

private theorem max_sub_max (x : ℝ) : max x 0 - max (-x) 0 = x := by
  rcases le_total 0 x with h | h
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]

private theorem surjective_project : Function.Surjective project := by
  rintro ⟨z, hz⟩
  obtain ⟨ha, hb, hc, hd⟩ := part_eq z
  have hn (i) : 0 ≤ part z i := by unfold part; split_ifs <;> exact le_max_right _ _
  have hs : ∑ i, part z i = 1 := by
    rw [sum_vertices, ha, hb, hc, hd, add_assoc (_ + _), max_add_max, max_add_max]
    exact hz
  have ho : ∀ ⦃i j⦄, 0 < part z i → 0 < part z j → i ≤ j ∨ j ≤ i := by
    intro i j hi hj
    by_contra h
    have hcases : ∀ i j : P, ¬(i ≤ j ∨ j ≤ i) →
        i = a ∧ j = b ∨ i = b ∧ j = a ∨ i = c ∧ j = d ∨ i = d ∧ j = c := by decide +kernel
    rcases hcases i j h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      simp [ha, hb, hc, hd] at hi hj <;> linarith
  refine ⟨⟨part z, hn, hs, ho⟩, Subtype.ext (Complex.ext ?_ ?_)⟩
  · change part z a - part z b = z.re
    rw [ha, hb, max_sub_max]
  · change part z c - part z d = z.im
    rw [hc, hd, max_sub_max]

/-- The four-point order realizes the ordinary circle. -/
def four : OfFinite circle4Code.Space ≃ₜ Circle := by
  have : CompactSpace (Realization P) := compactSpace_realization
  let e : Realization P ≃ₜ Diamond :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective project
      ⟨injective_project, surjective_project⟩) continuous_project
  unfold OfFinite
  rw [show Fintype.ofFinite circle4Code.Space = (inferInstance : Fintype P)
    from Subsingleton.elim _ _]
  exact e.trans radial

end TopologyByExample.FinitePoset.ElevenCircle
