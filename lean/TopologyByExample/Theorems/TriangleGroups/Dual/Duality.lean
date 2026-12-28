/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.IncidenceDown
public import TopologyByExample.Theorems.TriangleGroups.Dual.Prisms

/-!
# Filling three-cycles modulo an integer

Use dual edge integration with coefficients in the integers modulo
an arbitrary natural number. The case of modulus zero is the ordinary
integral statement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)
  (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ j, orderOf (u.rot j) = u.n j)

/-- Read a cycle as the two families of prism coefficients. -/
def weights {m : ℕ} (z : Ch (C₃ t u)) (h : ∀ v, (R.read 2 (D₃ t u z) v : ZMod m) = 0) :
    Balance t u (ZMod m) where
  fst e y := R.read 3 z (i12 e y)
  snd x e := R.read 3 z (i21 x e)
  fst_sum y d i := by
    have e := h (i02 (vertex d.val i) y)
    rw [R.read_D₃_i02 z d y i (ht i)] at e
    simpa only [Int.cast_sum, Int.cast_sub] using e
  snd_sum x d j := by
    have e := h (i20 x (vertex d.val j))
    rw [R.read_D₃_i20 z x d j (hu j)] at e
    simpa only [Int.cast_sum, Int.cast_sub] using e
  mixed x y i j := by
    have e := h (i11 (edge x i) (edge y j))
    rw [R.read_D₃_i11, Int.cast_sub, Int.cast_add, Int.cast_add, sub_eq_zero] at e
    exact e

variable [Group.IsPerfect G]

include ht hu in
/-- Every three-cycle in the orbit complex modulo `m` is the boundary
of the reduction of an integral chain. -/
theorem fill_mod (fin : R.Cocompact) {m : ℕ} (z : Ch (C₃ t u))
    (h : ∀ v, (R.read 2 (D₃ t u z) v : ZMod m) = 0) :
    ∃ w : Ch (C₄ t u), ∀ v, (R.read 3 (D₄ t u w) v : ZMod m) = R.read 3 z v := by
  let F := R.weights ht hu z h
  have hf (g e y) : F.fst (tr₁ (R.a g) e) ((R.b g).val * y) = F.fst e y :=
    congrArg (fun a : ℤ ↦ (a : ZMod m)) (R.read_invariant 3 z g (i12 e y))
  have hs (g x e) : F.snd ((R.a g).val * x) (tr₁ (R.b g) e) = F.snd x e :=
    congrArg (fun a : ℤ ↦ (a : ZMod m)) (R.read_invariant 3 z g (i21 x e))
  obtain ⟨f, inv, left, right⟩ := R.prisms F hf hs
  let _ := R.act 4
  have : Finite (Orbits G (Cells t u 4)) := finite_orbits G fin
  obtain ⟨w, hw⟩ := lift_invariant G (S := Cells t u 4) f (fun g p ↦ inv g p.1 p.2)
  have readw (x y) : (R.read 4 w (x, y) : ZMod m) = f (x, y) := hw (x, y)
  refine ⟨w, ?_⟩
  rintro (⟨x, e⟩ | ⟨e, y⟩)
  · change (R.read 3 (D₄ t u w) (i21 x e) : ZMod m) = _
    induction e using edge_cases with
    | h d i =>
      rw [read_D₄_i21, Int.cast_add, readw, readw]
      exact right _ _ _
  · change (R.read 3 (D₄ t u w) (i12 e y) : ZMod m) = _
    induction e using edge_cases with
    | h d i =>
      rw [read_D₄_i12, Int.cast_add, readw, readw]
      exact left _ _ _

end TopologyByExample.TriangleGroups.Dual.Diagram
