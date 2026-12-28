/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Division

/-!
# The integral orientation class of the quotient complex

A top cycle has alternating coefficients on adjacent pairs of
chambers, so its quotient coefficients are specified by the one at
the identity. Every integer occurs by assigning signed copies of it
to all pairs of chambers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

/-- Evaluate a cycle at the orbit of the identity pair of chambers. -/
def degree : R.Cycles 3 →ₗ[ℤ] ℤ :=
  letI := R.act 4
  (Finsupp.lapply (orbitOf G (S := Cells t u 4) (1, 1))).comp
    ((R.projectCells 4).comp (R.Cycles 3).subtype)

theorem degree_apply (z) : R.degree z = R.read 4 z.val (1, 1) := rfl

theorem degree_zero (z : R.Cycles 3) :
    R.degree z = 0 ↔ R.projectCells 4 z.val = 0 := by
  rw [degree_apply, project_zero]
  refine ⟨fun he ↦ ?_, fun h ↦ h _⟩
  have h : R.projectCells 3 (D₄ t u z.val) = 0 := (R.cycle_iff _ _).mp z.property
  have boundary := (R.project_zero 3 _).mp h
  have first (x : t.W) : R.read 4 z.val (x, 1) = 0 := by
    induction x using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => exact he
    | mul_simple_right x i ih =>
      have e := boundary (i12 (edge x i) 1)
      rw [read_D₄_i12, ih, zero_add] at e
      exact e
  rintro ⟨x, y⟩
  induction y using u.matrix.toCoxeterSystem.simple_induction_right with
  | one => exact first x
  | mul_simple_right y j ih =>
    have e := boundary (i21 x (edge y j))
    rw [read_D₄_i21, ih, zero_add] at e
    exact e

private theorem orient (fin : R.Cocompact) (k : ℤ) :
    ∃ z : Ch (C₄ t u), ∀ x y, R.read 4 z (x, y) = phase x y * k := by
  let _ := R.act 4
  have : Finite (Orbits G (Cells t u 4)) := finite_orbits G fin
  let f (p : Cells t u 4) : ZMod 0 := ((phase p.1 p.2 * k : ℤ) : ZMod 0)
  have h (g : G) (p : Cells t u 4) : f (g • p) = f p := by
    obtain ⟨x, y⟩ := p
    change f ((R.a g).val * x, (R.b g).val * y) = _
    simp only [f, phase, sign_translate]
    rfl
  obtain ⟨z, hz⟩ := lift_invariant G f h
  refine ⟨z, fun x y ↦ ?_⟩
  exact hz (x, y)

theorem degree_surjective (fin : R.Cocompact) : Function.Surjective R.degree := by
  intro k
  obtain ⟨z, hz⟩ := R.orient fin k
  have h : z ∈ R.Cycles 3 := by
    rw [cycle_iff, project_zero]
    rintro (⟨x, e⟩ | ⟨e, y⟩)
    · change R.read 3 (D₄ t u z) (i21 x e) = 0
      induction e using edge_cases with
      | h d j => rw [read_D₄_i21, hz, hz, phase_right, neg_mul, add_neg_cancel]
    · change R.read 3 (D₄ t u z) (i12 e y) = 0
      induction e using edge_cases with
      | h d i => rw [read_D₄_i12, hz, hz, phase_left, neg_mul, add_neg_cancel]
  refine ⟨⟨z, h⟩, ?_⟩
  change R.read 4 z (1, 1) = k
  rw [hz]
  simp [phase, sign]

end TopologyByExample.TriangleGroups.Dual.Diagram
