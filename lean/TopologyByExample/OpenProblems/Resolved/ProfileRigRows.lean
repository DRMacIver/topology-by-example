/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigInput
import Mathlib.Tactic

/-!
# Doubled permutation modules

The two copies carry opposite bilinear forms. Their diagonal is its
own orthogonal for the alternating form. An acting element rotates only
the first copy, so preserving the diagonal tests the kernel.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


/-- A copy of the symplectic permutation module. -/
abbrev Plane (X : Type) := (X →₀ ZMod 2) × (X →₀ ZMod 2)

/-- Its double, with the group acting on the first plane only. -/
abbrev Row (X : Type) := Plane X × Plane X

section Vector

variable {X H : Type} [Group H] [MulAction H X]

/-- Dot product of finitely supported vectors. -/
def dot (u v : X →₀ ZMod 2) : ZMod 2 := u.sum fun i c ↦ c * v i

private theorem dot_add (u v w : X →₀ ZMod 2) : dot (u + v) w = dot u w + dot v w :=
  Finsupp.sum_add_index' (fun _ ↦ by simp) fun _ _ _ ↦ add_mul ..

private theorem add_dot (u v w : X →₀ ZMod 2) : dot u (v + w) = dot u v + dot u w := by
  simp [dot, Finsupp.sum, mul_add, Finset.sum_add_distrib]

private theorem dot_single (u : X →₀ ZMod 2) (i : X) : dot u (Finsupp.single i 1) = u i := by
  classical
  simp [dot, Finsupp.sum, Finsupp.single_apply, eq_comm]

private theorem single_dot (u : X →₀ ZMod 2) (i : X) : dot (Finsupp.single i 1) u = u i := by
  simp [dot]

private theorem dot_zero (v : X →₀ ZMod 2) : dot v 0 = 0 := by simp [dot]

private theorem zero_dot (v : X →₀ ZMod 2) : dot 0 v = 0 := by simp [dot]

private theorem dot_perm (e : X ≃ X) (u v : X →₀ ZMod 2) :
    dot (Finsupp.equivMapDomain e u) (Finsupp.equivMapDomain e v) = dot u v := by
  simp [dot]

/-- A bilinear form vanishing on the diagonal. -/
def form (u v : Row X) : ZMod 2 := dot u.1.1 v.1.2 - dot u.2.1 v.2.2

@[simp] theorem form_zero (x : Row X) : form x 0 = 0 := by simp [form, dot]

@[simp] theorem zero_form (x : Row X) : form 0 x = 0 := by simp [form, dot]

theorem form_add (u v w : Row X) : form u (v + w) = form u v + form u w := by
  simp only [form, Prod.snd_add, Prod.fst_add, add_dot]; abel

theorem add_form (u v w : Row X) : form (u + v) w = form u w + form v w := by
  simp only [form, Prod.snd_add, Prod.fst_add, dot_add]; abel

theorem form_diag {u v : Row X} (hu : u.1 = u.2) (hv : v.1 = v.2) : form u v = 0 := by
  simp only [form, hu, hv, sub_self]

/-- Commuting with all diagonal vectors forces a vector onto the diagonal. -/
theorem orthogonal {u : Row X} (h : ∀ z : Plane X, form u (z, z) = form (z, z) u) :
    u.1 = u.2 := by
  apply Prod.ext
  · ext i
    have he := h (0, Finsupp.single i 1)
    simpa [form, dot_single, zero_dot, sub_eq_zero] using he
  ext i
  have he := h (Finsupp.single i 1, 0)
  simpa [form, single_dot, dot_zero, sub_eq_zero] using he.symm

/-- Apply the permutation to the first plane. -/
def move (h : H) (v : Row X) : Row X :=
  ((Finsupp.equivMapDomain (MulAction.toPerm h) v.1.1,
    Finsupp.equivMapDomain (MulAction.toPerm h) v.1.2), v.2)

@[simp] theorem move_zero (g : H) : move g (0 : Row X) = 0 := by simp [move]

@[simp] theorem move_one (v : Row X) : move (1 : H) v = v := by
  ext <;> simp [move]

theorem move_mul (g h : H) (v : Row X) : move (g * h) v = move g (move h v) := by
  ext <;> simp [move, mul_smul]

theorem move_add (h : H) (u v : Row X) : move h (u + v) = move h u + move h v := by
  ext <;> simp [move]

@[simp] theorem form_move (h : H) (u v : Row X) :
    form (move h u) (move h v) = form u v := by simp [form, move, dot_perm]

theorem move_diag {h : H}
    (hh : ∀ z : Plane X, (move h (z, z)).1 = (move h (z, z)).2) : ∀ x : X, h • x = x := by
  classical
  intro i
  have he := congrArg Prod.fst (hh (Finsupp.single i 1, 0))
  have he' := congrArg (fun u : X →₀ ZMod 2 ↦ u i) he
  by_contra hn
  simp [move, Ne.symm hn] at he'

theorem move_eq {h : H} (hh : ∀ i : X, h • i = i) (u : Row X) : move h u = u := by
  have he : MulAction.toPerm h = Equiv.refl X := Equiv.ext hh
  simp [move, he]

private theorem perm_finite {h : H} {u : X →₀ ZMod 2} (hh : ∀ i ∈ u.support, h • i = i) :
    Finsupp.equivMapDomain (MulAction.toPerm h) u = u := by
  ext i
  change u (h⁻¹ • i) = u i
  by_cases hi : i ∈ u.support
  · rw [inv_smul_eq_iff.mpr (hh i hi).symm]
  have hn : h⁻¹ • i ∉ u.support := by
    intro h'
    have he := hh _ h'
    rw [smul_inv_smul] at he
    exact hi (he.symm ▸ h')
  exact (not_ne_iff.mp (mt Finsupp.mem_support_iff.mpr hn)).trans
    (not_ne_iff.mp (mt Finsupp.mem_support_iff.mpr hi)).symm

/-- Each vector is supported on finitely many letters. -/
theorem move_eventually {A : Type} {l : Filter A} {h : A → H}
    (hh : ∀ i : X, ∀ᶠ a in l, h a • i = i) (u : Row X) : ∀ᶠ a in l, move (h a) u = u := by
  filter_upwards [eventually_all_finset u.1.1.support |>.mpr (fun i _ ↦ hh i),
    eventually_all_finset u.1.2.support |>.mpr (fun i _ ↦ hh i)] with a h₁ h₂
  simp [move, perm_finite h₁, perm_finite h₂]

end Vector

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
