/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Torsion

/-!
# Shortest distances between vertex orbits

Firing a negative coordinate decreases the corresponding vertex height
strictly. Thus the closest pairs of vertices of two distinct prescribed
types are precisely those contained in a single chamber.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Real Relation

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature}

/-- Equality under a chain of moves forces every move to preserve the
anchored vertex. -/
theorem reduction {x y : t.Game} (h : ReflTransGen t.Step x y) (i : Fin 3) :
    t.height i y.1 ≤ t.height i x.1 ∧
    ∃ w, y = t.push w x ∧
      (t.height i y.1 = t.height i x.1 → t.act w (t.vertex i) = t.vertex i) := by
  induction h with
  | refl => exact ⟨le_rfl, 1, (t.push_one _).symm, fun _ ↦ t.act_one _⟩
  | @tail a b _ hs ih =>
    obtain ⟨hle, w, hw, hf⟩ := ih
    have hk := hs.le i
    refine ⟨hk.trans hle, ?_⟩
    obtain ⟨_, j, hj, rfl⟩ := hs
    refine ⟨t.s j * w, by rw [push_mul, ← hw], fun he ↦ ?_⟩
    rw [act_mul, hf (hle.antisymm (he.ge.trans hk)), act_s]
    apply t.ref_fixed
    apply t.vertex_zero
    rintro rfl
    have hh := hk.antisymm (hle.trans he.ge)
    rw [push_s, Prod.fst, height_ref] at hh
    exact (add_lt_of_neg_right _ (mul_neg_of_neg_of_pos
      (mul_neg_of_pos_of_neg two_pos hj) t.gap_pos)).ne hh

theorem nearest (i j : Fin 3) (u : t.W) :
    t.form (t.vertex i) (t.vertex j) ≤ t.form (t.vertex i) (t.act u (t.vertex j)) ∧
      (t.form (t.vertex i) (t.vertex j) = t.form (t.vertex i) (t.act u (t.vertex j)) →
        ∃ w, t.act w (t.vertex i) = t.vertex i ∧
          t.act w (t.act u (t.vertex j)) = t.vertex j) := by
  obtain ⟨a, h, ha⟩ := finish (x := (t.act u (t.vertex j), 1))
    (t.act_mem _ (t.vertex_mem j).1)
  obtain ⟨hl, w, rfl, hw⟩ := reduction h i
  change t.act w (t.act u (t.vertex j)) ∈ _ at ha
  rw [← act_mul] at ha
  have he := t.unique_point (t.vertex_mem j) ha
  rw [act_mul] at he
  simp only [push, he] at hl hw
  rw [vertex_form, vertex_form]
  have hp := inv_pos.mpr (t.sin_angle_pos i)
  exact ⟨mul_le_mul_of_nonneg_left hl hp.le, fun hk ↦
    ⟨w, hw (mul_left_cancel₀ hp.ne' hk), he⟩⟩

end Signature

end TopologyByExample.TriangleGroups
