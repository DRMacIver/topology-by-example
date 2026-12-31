/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Torsion

/-!
# Infinitude of the reflection groups

A finite reflection group would have a fixed point obtained by summing
an orbit and normalizing. A point fixed by all the reflections would lie
on all three walls.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups

open Set

namespace Signature

/-- Each of these triangle reflection groups is infinite. -/
theorem infinite (t : Signature) : Infinite t.W := by
  constructor
  intro h
  let := Fintype.ofFinite t.W
  let f (w : t.W) := t.act w (t.vertex 0)
  let x := t.unit (∑ w, f w)
  have hx : x ∈ t.sheet := centre_mem (f := f) (fun w ↦ t.act_mem _ (t.vertex_mem 0).1)
  obtain ⟨i, hi⟩ := t.has_positive hx
  have he : t.act (t.s i) x = x := by
    unfold x
    rw [act_unit, map_sum]
    apply congrArg t.unit
    have hm (a) : t.act (t.s i) (f a) = f (t.s i * a) := (t.act_mul _ _ _).symm
    simp_rw [hm]
    exact Equiv.sum_comp (Equiv.mulLeft (t.s i)) f
  rw [act_s] at he
  have hneg : 0 < -x i := by rw [← t.ref_self i x, he]; exact hi
  exact (neg_pos.mp hneg).not_ge hi.le

end Signature

namespace Letters

open Signature

/-- The finite transversal transfers infinitude to the fibre product. -/
theorem gamma_infinite : Infinite Gamma := by
  have := first.infinite
  obtain ⟨S, hS, ht⟩ := transversal
  constructor
  intro h
  have hr : (univ : Set first.W).Finite := by
    refine ((finite_range one).image2 (· * ·) (hS.image Prod.fst)).subset ?_
    intro w _
    obtain ⟨x, hx, g, he⟩ := ht (w, 1)
    exact ⟨_, mem_range_self g, x.1, ⟨_, hx, rfl⟩, congrArg Prod.fst he⟩
  exact infinite_univ hr

end Letters

end TopologyByExample.TriangleGroups
