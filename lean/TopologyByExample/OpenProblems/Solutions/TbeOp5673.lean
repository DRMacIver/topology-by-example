/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5673: the nested angles space is not rigid

We disprove `FrontierMined.PartialMatchNestedAnglesHasRigid`. Left of the line `x = -1` the nested
angles space consists only of horizontal lines (the horizontal axis and the half-lines
`y = 1 / (n + 1)`), since the segments lie in `x ≥ 0`. The homeomorphism `g` of the real line
equal to the identity on `[-1, ∞)` and to `x ↦ 2x + 1` on `(-∞, -1]` therefore gives a
homeomorphism `(x, y) ↦ (g x, y)` of the plane mapping the space onto itself; it moves the point
`(-2, 0)` to `(-3, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5673

open TopologyByExample TopologyByExample.OpenProblems NestedAngles Set

/-- The homeomorphism of the line stretching `(-∞, -1]`. -/
private noncomputable def g (x : ℝ) : ℝ := min x (2 * x + 1)

/-- The inverse of `g`. -/
private noncomputable def gInv (x : ℝ) : ℝ := max x ((x - 1) / 2)

private theorem gInv_g (x : ℝ) : gInv (g x) = x := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem g_gInv (x : ℝ) : g (gInv x) = x := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem mem_map {f : ℝ → ℝ} (hf0 : ∀ x, 0 ≤ x → f x = x)
    (hfle : ∀ m : ℕ, ∀ x, x ≤ (m : ℝ) + 1 → f x ≤ (m : ℝ) + 1)
    {p : ℝ × ℝ} (hp : p ∈ nestedAngles) : ((f p.1, p.2) : ℝ × ℝ) ∈ nestedAngles := by
  rcases hp with hp | hp
  · obtain ⟨m, hm | hm⟩ := mem_iUnion.1 hp
    · refine Or.inl (mem_iUnion.2 ⟨m, Or.inl ?_⟩)
      obtain ⟨h1, h2, h3⟩ := hm
      exact ⟨by rw [hf0 _ h1]; exact h1, by rw [hf0 _ h1]; exact h2, by rw [hf0 _ h1]; exact h3⟩
    · exact Or.inl (mem_iUnion.2 ⟨m, Or.inr ⟨hfle m _ hm.1, hm.2⟩⟩)
  · exact Or.inr hp

/-- The homeomorphism `(x, y) ↦ (g x, y)` of the nested angles. -/
private noncomputable def stretch : NestedAngles ≃ₜ NestedAngles where
  toFun p := ⟨(g p.val.1, p.val.2), mem_map (f := g)
    (fun x hx ↦ by simp only [g]; exact min_eq_left (by linarith))
    (fun m x hx ↦ (min_le_left _ _).trans hx) p.property⟩
  invFun p := ⟨(gInv p.val.1, p.val.2), mem_map (f := gInv)
    (fun x hx ↦ by simp only [gInv]; exact max_eq_left (by linarith))
    (fun m x hx ↦ max_le hx (by linarith [(m.cast_nonneg' : (0 : ℝ) ≤ m)])) p.property⟩
  left_inv p := Subtype.ext (Prod.ext (gInv_g _) rfl)
  right_inv p := Subtype.ext (Prod.ext (g_gInv _) rfl)
  continuous_toFun := by unfold g; fun_prop
  continuous_invFun := by unfold gInv; fun_prop

/-- TBE-OP-5673 fails: stretching the part of the space left of `x = -1` is a homeomorphism other
than the identity. -/
theorem disproved : ¬FrontierMined.PartialMatchNestedAnglesHasRigid := by
  intro h
  have := congrArg (fun p : NestedAngles ↦ p.val.1)
    (congrFun (congrArg DFunLike.coe (h.out stretch)) ⟨(-2, 0), Or.inr rfl⟩)
  simp [stretch, g] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5673
