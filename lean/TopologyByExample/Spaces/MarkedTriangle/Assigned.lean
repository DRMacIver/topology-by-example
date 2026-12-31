/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Realize

/-!
# Reading labels from a lifted action

Words act on the additive coordinate by translations because
both generators do. Reading off these translations recovers a
path cocycle and hence a character of the marked stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv

namespace TopologyByExample.TriangleGroups.Marked.Flow

open Signature

variable {A : Type*} [AddCommGroup A] (u : Flow A)

/-- Elements acting by translations in the second coordinate. -/
def affine (f : first.D →* Perm (Sheet × A)) : Subgroup first.D where
  carrier := {g | ∃ l : Sheet → A, ∀ i z, f g (i, z) = (sheets g i, l i + z)}
  one_mem' := ⟨fun _ ↦ 0, fun i z ↦ by simp⟩
  mul_mem' := by
    rintro g h ⟨l, hl⟩ ⟨k, hk⟩
    refine ⟨fun i ↦ l (sheets h i) + k i, fun i z ↦ ?_⟩
    rw [map_mul, map_mul, Perm.mul_apply, Perm.mul_apply, hk, hl, add_assoc]
  inv_mem' := by
    rintro g ⟨l, hl⟩
    refine ⟨fun i ↦ -l (sheets g⁻¹ i), fun i z ↦ ?_⟩
    rw [map_inv, map_inv]
    apply (f g).injective
    rw [← Perm.mul_apply, mul_inv_cancel, Perm.one_apply, hl]
    simp

theorem assigns : ∃ l : Labels A,
    (∀ i, l.val (first.rot 0) i = u.val i) ∧
    (∀ i, l.val (first.rot 1) i = -u.val (right i)) := by
  obtain ⟨f, hf, hg⟩ := u.lifted
  have ht : affine f = ⊤ := by
    apply first.generated
    · refine ⟨u.val, fun i z ↦ ?_⟩
      rw [hf, sheets_left]
      rfl
    refine ⟨fun i ↦ -u.val (right i), fun i z ↦ ?_⟩
    rw [hg, sheets_right]
    rfl
  let l (g : first.D) (i : Sheet) := (f g (i, 0)).2
  have he (g : first.D) (i : Sheet) (z : A) : f g (i, z) = (sheets g i, l g i + z) := by
    obtain ⟨k, hk⟩ := (show g ∈ affine f by rw [ht]; exact Subgroup.mem_top _)
    simp [l, hk]
  refine ⟨⟨l, fun g h i ↦ ?_⟩, fun i ↦ ?_, fun i ↦ ?_⟩
  · change (f (g * h) (i, 0)).2 = _
    rw [map_mul, Perm.mul_apply, he h, add_zero, he g]
  · change (f (first.rot 0) (i, 0)).2 = _
    rw [hf]
    exact add_zero _
  change (f (first.rot 1) (i, 0)).2 = _
  rw [hg]
  exact add_zero _

/-- A choice of labelling realising the flow. -/
def labels : Labels A := u.assigns.choose

theorem labels_left (s : Sheet) : u.labels.val (first.rot 0) s = u.val s :=
  u.assigns.choose_spec.1 _

theorem labels_right (s : Sheet) : u.labels.val (first.rot 1) s = -u.val (right s) :=
  u.assigns.choose_spec.2 _

theorem labels_step (s : Sheet) : u.labels.val step s = 0 := by
  rw [step, Labels.mul, labels_left, labels_right, sheets_right, add_neg_cancel]

end TopologyByExample.TriangleGroups.Marked.Flow
