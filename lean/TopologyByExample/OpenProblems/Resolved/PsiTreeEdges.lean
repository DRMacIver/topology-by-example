/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiTree
import Mathlib.Tactic.Linarith

/-!
# A finite-exception criterion for continuity on the tree

An exceptional edge leads into a subtree containing some value far from
the value at its parent. Testing just the two endpoints would miss possible
excursions farther up the tree. Continuity limits the number of exceptional
edges at each node. Induction gives a finite bound at each whole level.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PsiTree

/-- Edges starting at depth n whose subtrees have a deviation greater than δ. -/
def bad (f : X → ℝ) (n : ℕ) (δ : ℝ) : Set (X × ℝ) :=
  {e | depth e.1 = n ∧ ∃ x ∈ cone (child e.1 e.2), δ < dist (f x) (f e.1)}

private theorem parent (t : X) (n : ℕ) (ht : depth t = n + 1) :
    ∃ (p : X) (b : ℝ), t = child p b ∧ depth p = n := by
  have hn : t.path ≠ [] := by
    intro h
    simp [depth, h] at ht
  let p : X := ⟨t.path.dropLast⟩
  let b := t.path.getLast hn
  have h : t = child p b := X.ext (List.dropLast_append_getLast hn).symm
  rw [h, child_depth] at ht
  exact ⟨p, b, h, Nat.succ.inj ht⟩

private theorem finite_edges {f : X → ℝ} (hf : Continuous f) (t : X)
    {δ : ℝ} (hδ : 0 < δ) :
    {a | ∃ x ∈ cone (child t a), δ < dist (f x) (f t)}.Finite := by
  obtain ⟨S, hs, h⟩ := large (Metric.isOpen_ball.preimage hf)
    (show t ∈ f ⁻¹' Metric.ball (f t) δ from Metric.mem_ball_self hδ)
  refine hs.subset ?_
  rintro a ⟨x, hx, hlt⟩
  exact by_contra fun ha ↦ hlt.not_ge (Metric.mem_ball.mp (h a ha hx)).le

/-- Only finitely many edges at a given level have an excursion of the
prescribed size, no matter how deep the excursion takes place. -/
theorem finite_bad {f : X → ℝ} (hf : Continuous f) (n : ℕ)
    {δ : ℝ} (hδ : 0 < δ) : (bad f n δ).Finite := by
  let B (t : X) (r : ℝ) := {a | ∃ x ∈ cone (child t a), r < dist (f x) (f t)}
  induction n generalizing δ with
  | zero =>
    refine ((finite_edges hf root hδ).image (fun a ↦ (root, a))).subset ?_
    rintro ⟨t, a⟩ ⟨ht, h⟩
    have he : t = root := X.ext (List.length_eq_zero_iff.mp ht)
    subst t
    exact ⟨a, h, rfl⟩
  | succ n ih =>
    let S := bad f n (δ / 2)
    let C (e : X × ℝ) := child e.1 e.2
    have hs : S.Finite := ih (half_pos hδ)
    have hfin : (⋃ e ∈ S, (fun a ↦ (C e, a)) '' B (C e) δ).Finite :=
      hs.biUnion fun e _ ↦ (finite_edges hf (C e) hδ).image _
    refine hfin.subset ?_
    rintro ⟨t, a⟩ ⟨ht, x, hx, hlt⟩
    obtain ⟨p, b, rfl, hp⟩ := parent t n ht
    have h : (p, b) ∈ S := by
      refine ⟨hp, ?_⟩
      by_cases h' : δ / 2 < dist (f x) (f p)
      · exact ⟨x, below _ a hx, h'⟩
      refine ⟨child p b, self _, ?_⟩
      have hu := dist_triangle_right (f x) (f (child p b)) (f p)
      change δ < dist (f x) (f (child p b)) at hlt
      change δ / 2 < dist (f (child p b)) (f p)
      linarith
    exact mem_iUnion₂.mpr ⟨(p, b), h, a, ⟨x, hx, hlt⟩, rfl⟩

/-- The converse only needs excursions at a sequence of thresholds approaching zero. -/
theorem continuous_of_finite {f : X → ℝ}
    (h : ∀ n k : ℕ, (bad f n (1 / ((k : ℝ) + 1))).Finite) : Continuous f := by
  refine continuous_iff_continuousAt.mpr fun t ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
  let S := Prod.snd '' bad f (depth t) (1 / ((k : ℝ) + 1))
  have hs : S.Finite := (h _ _).image _
  let W := ⋃ a ∈ S, cone (child t a)
  have hw : IsClosed W := hs.isClosed_biUnion fun a _ ↦ (clopen _).isClosed
  have ht : t ∈ cone t \ W := by
    refine ⟨self t, ?_⟩
    intro h'
    obtain ⟨a, _, ha⟩ := mem_iUnion₂.mp h'
    exact outside _ _ ha
  filter_upwards [((clopen t).isOpen.sdiff hw).mem_nhds ht] with x hx
  by_cases he : x = t
  · rw [he, dist_self]
    exact hε
  obtain ⟨a, ha⟩ := next hx.1 he
  refine lt_of_le_of_lt (le_of_not_gt ?_) hk
  exact fun hn ↦ hx.2 (mem_iUnion₂.mpr ⟨a, ⟨(t, a), ⟨rfl, x, ha, hn⟩, rfl⟩, ha⟩)

end TopologyByExample.OpenProblems.Resolved.PsiTree
