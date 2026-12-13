/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI

/-!
# TBE-OP-5634: the infinite cage is not rigid

We disprove `FrontierMined.PartialMatchInfiniteCageHasRigid`. In the slab `0 ≤ y < 1 / 4` the
infinite cage consists only of the initial parts of the segments `Aₙ` (points `(1 / n, y, 0)`),
since the segments `Bₙ` and the arcs `Cₙ` lie in `y ≥ 3 / 2`. Let `g` be the piecewise linear
homeomorphism of the real line which is the identity outside `[0, 1 / 4]` and sends `1 / 8` to
`1 / 16`. Then `(x, y, z) ↦ (x, g y, z)` is a homeomorphism of space mapping the cage onto itself,
and it moves the point `(1, 1 / 8, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5634

open TopologyByExample TopologyByExample.OpenProblems InfiniteCage Set

/-- A piecewise linear homeomorphism of the line, the identity outside `[0, 1 / 4]`. -/
private noncomputable def g (y : ℝ) : ℝ := min y (max (y / 2) (3 * y / 2 - 1 / 8))

/-- The inverse of `g`. -/
private noncomputable def gInv (y : ℝ) : ℝ := max y (min (2 * y) ((2 * y + 1 / 4) / 3))

private theorem gInv_g (y : ℝ) : gInv (g y) = y := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem g_gInv (y : ℝ) : g (gInv y) = y := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem mem_map {f : ℝ → ℝ} (hf1 : ∀ y, 1 / 4 ≤ y → f y = y)
    (hf2 : ∀ y, 0 ≤ y → y ≤ 1 / 4 → 0 ≤ f y ∧ f y ≤ 1 / 4)
    {p : ℝ × ℝ × ℝ} (hp : p ∈ cage) : ((p.1, f p.2.1, p.2.2) : ℝ × ℝ × ℝ) ∈ cage := by
  obtain ⟨m, hm⟩ := mem_iUnion.1 hp
  refine mem_iUnion.2 ⟨m, ?_⟩
  have hm0 : (0 : ℝ) ≤ m := m.cast_nonneg'
  rcases hm with (hm | hm) | hm
  · rw [mem_segA] at hm
    obtain ⟨h1, h2, h3, h4⟩ := hm
    refine Or.inl (Or.inl (mem_segA.2 ⟨h1, ?_⟩))
    rcases le_or_gt (1 / 4) p.2.1 with hy | hy
    · rw [hf1 _ hy]
      exact ⟨h2, h3, h4⟩
    · obtain ⟨h5, h6⟩ := hf2 _ h2 hy.le
      exact ⟨h5, by linarith, h4⟩
  · have hy : 1 / 4 ≤ p.2.1 := by rw [mem_segB] at hm; linarith [hm.2.1]
    refine Or.inl (Or.inr ?_)
    rw [hf1 _ hy]
    exact hm
  · have hy : 1 / 4 ≤ p.2.1 := by rw [mem_arcC] at hm; linarith [hm.2.2.1]
    refine Or.inr ?_
    rw [hf1 _ hy]
    exact hm

/-- The homeomorphism `(x, y, z) ↦ (x, g y, z)` of the infinite cage. -/
private noncomputable def slide : InfiniteCage ≃ₜ InfiniteCage where
  toFun p := ⟨(p.val.1, g p.val.2.1, p.val.2.2), mem_map (f := g)
    (fun y hy ↦ by simp only [g, min_def, max_def]; split_ifs <;> linarith)
    (fun y h0 h1 ↦ by simp only [g, min_def, max_def]; split_ifs <;> constructor <;> linarith)
    p.property⟩
  invFun p := ⟨(p.val.1, gInv p.val.2.1, p.val.2.2), mem_map (f := gInv)
    (fun y hy ↦ by simp only [gInv, min_def, max_def]; split_ifs <;> linarith)
    (fun y h0 h1 ↦ by simp only [gInv, min_def, max_def]; split_ifs <;> constructor <;> linarith)
    p.property⟩
  left_inv p := Subtype.ext (Prod.ext rfl (Prod.ext (gInv_g _) rfl))
  right_inv p := Subtype.ext (Prod.ext rfl (Prod.ext (g_gInv _) rfl))
  continuous_toFun := by unfold g; fun_prop
  continuous_invFun := by unfold gInv; fun_prop

/-- TBE-OP-5634 fails: sliding the initial parts of the segments `Aₙ` is a homeomorphism of the
cage other than the identity. -/
theorem disproved : ¬FrontierMined.PartialMatchInfiniteCageHasRigid := by
  intro h
  have hmem : ((1, 1 / 8, 0) : ℝ × ℝ × ℝ) ∈ cage :=
    mem_iUnion.2 ⟨0, Or.inl (Or.inl (mem_segA.2 ⟨by norm_num, by norm_num, by norm_num, rfl⟩))⟩
  have := congrArg (fun p : InfiniteCage ↦ p.val.2.1)
    (congrFun (congrArg DFunLike.coe (h.out slide)) ⟨_, hmem⟩)
  simp only [slide, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, Homeomorph.refl_apply,
    id_eq, g] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5634
