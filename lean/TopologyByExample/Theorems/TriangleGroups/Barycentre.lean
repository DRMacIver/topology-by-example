/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Vertices
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Barycentres of finite orbits on the hyperboloid

A nonempty finite family of points has a sum in the positive cone.
Normalizing that sum gives a point fixed by any word permuting the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature} {A : Type*}

theorem form_sum (t : Signature) (s : Finset A) (f : A → Coord) (x : Coord) :
    t.form (∑ i ∈ s, f i) x = ∑ i ∈ s, t.form (f i) x := by
  simp only [form, Finset.sum_apply, Finset.sum_mul, Finset.sum_add_distrib]

theorem form_sum' (t : Signature) (s : Finset A) (f : A → Coord) (x : Coord) :
    t.form x (∑ i ∈ s, f i) = ∑ i ∈ s, t.form x (f i) := by
  rw [form_symm, form_sum]
  exact Finset.sum_congr rfl fun _ _ ↦ t.form_symm _ _

theorem centre_mem [Fintype A] [Nonempty A] {f : A → Coord} (hf : ∀ a, f a ∈ t.sheet) :
    t.unit (∑ i, f i) ∈ t.sheet := by
  apply t.unit_mem
  · rw [form_sum]
    refine Finset.sum_pos (fun i _ ↦ ?_) Finset.univ_nonempty
    rw [form_sum']
    exact Finset.sum_pos (fun j _ ↦ form_of_mem (hf i) (hf j)) Finset.univ_nonempty
  rw [← form_axis, form_sum']
  exact Finset.sum_pos (fun j _ ↦ by rw [form_axis]; exact (hf j).2) Finset.univ_nonempty

/-- Every word of finite order fixes a point on the upper sheet. -/
theorem fixed_of_torsion {w : t.W} (h : IsOfFinOrder w) : ∃ x ∈ t.sheet, t.act w x = x := by
  let Z := Subgroup.zpowers w
  have hf : (Z : Set t.W).Finite := h.finite_powers.subset
    (fun _ hy ↦ h.mem_powers_iff_mem_zpowers.mpr hy)
  let : Fintype Z := hf.fintype
  let f (a : Z) := t.act a.val (t.vertex 0)
  let b : Z := ⟨w, Subgroup.mem_zpowers w⟩
  refine ⟨_, centre_mem (f := f) (fun i ↦ t.act_mem _ (t.vertex_mem 0).1), ?_⟩
  rw [act_unit, map_sum]
  apply congrArg t.unit
  have he (a) : t.act w (f a) = f (b * a) := (t.act_mul w a.val _).symm
  simp_rw [he]
  exact Equiv.sum_comp (Equiv.mulLeft b) f

end Signature

end TopologyByExample.TriangleGroups
