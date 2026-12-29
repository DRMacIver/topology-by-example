/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.PrismIncidence
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Gradients

/-!
# Prism cycles are signed gradients

Integrating the three incidence equations gives a potential on
chamber pairs. Conversely the signed gradient of any such function
satisfies all the incidence equations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Product

variable {t u : Signature} [Infinite t.W] [Infinite u.W] {G A : Type} [Group G]
  [AddCommGroup A] (R : Diagram t u G) (a : Rep G A)
  [Finite (Orbits G (R.rows.B 3))]
  (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ i, orderOf (u.rot i) = u.n i)

/-- Read a twisted three-cycle as two families of prism coefficients. -/
def prismBalance (z : Row R 3 A) (h : differential R.rows a 2 z = 0) : Balance t u A where
  fst e y := rowValue R a 3 (i12 e y) z
  snd x e := rowValue R a 3 (i21 x e) z
  fst_sum y d i := by rw [← rowValue_D₃_i02 R a z d y i (ht i), h, map_zero]
  snd_sum x e j := by rw [← rowValue_D₃_i20 R a z x e j (hu j), h, map_zero]
  mixed x y i j := by rw [← sub_eq_zero, ← rowValue_D₃_i11, h, map_zero]

include ht hu

theorem prism_potential (z : Row R 3 A) (h : differential R.rows a 2 z = 0) :
    ∃ p : t.W × u.W → A, ∀ s, rowValue R a 3 s z = gradient p s := by
  obtain ⟨f, hf, hs⟩ := (prismBalance R a ht hu z h).potential
  refine ⟨fun w ↦ f w.1 w.2, ?_⟩
  rintro (⟨x, e⟩ | ⟨e, y⟩)
  · induction e using edge_cases with
    | h d j =>
      change rowValue R a 3 (i21 x (edge d.val j)) z = gradient _ (i21 _ _)
      rw [gradient_right]
      dsimp only
      rw [hs, phase_cancel]
      rfl
  induction e using edge_cases with
  | h d i =>
    change rowValue R a 3 (i12 (edge d.val i) y) z = gradient _ (i12 _ _)
    rw [gradient_left]
    dsimp only
    rw [hf, phase_cancel]
    rfl

theorem cycle_of_gradient (z : Row R 3 A) (p : t.W × u.W → A)
    (h : ∀ s, rowValue R a 3 s z = gradient p s) : differential R.rows a 2 z = 0 := by
  apply read_ext a
  intro s
  rw [map_zero]
  change C₂ t u at s
  change rowValue R a 2 s _ = _
  rcases s with ⟨x, v⟩ | ⟨e, f⟩ | ⟨v, y⟩
  · induction v using vertex_cases with
    | h d j =>
      change rowValue R a 2 (i20 x (vertex d.val j)) _ = _
      rw [rowValue_D₃_i20 _ _ _ _ _ _ (hu j)]
      simp only [h]
      exact (gradientBalance p).snd_sum x d j
  · induction e using edge_cases with
    | h d i =>
      induction f using edge_cases with
      | h e j =>
        change rowValue R a 2 (i11 (edge d.val i) (edge e.val j)) _ = _
        rw [rowValue_D₃_i11, h, h, h, h, sub_eq_zero]
        exact (gradientBalance p).mixed _ _ _ _
  induction v using vertex_cases with
  | h d i =>
    change rowValue R a 2 (i02 (vertex d.val i) y) _ = _
    rw [rowValue_D₃_i02 _ _ _ _ _ _ (ht i)]
    simp only [h]
    exact (gradientBalance p).fst_sum y d i

end TopologyByExample.TriangleGroups.Dual.Twisted
