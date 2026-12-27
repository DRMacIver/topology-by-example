/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Overlap
public import TopologyByExample.Theorems.HigmanCores.Group.Checked
public import TopologyByExample.Theorems.HigmanCores.Group.Chart

/-!
# Extending a solution of the Higman relations

Use the prescribed words on the second region and the identity
on the modified wing. They agree on the common suborder. Each triangle
belongs to the upper set containing its first vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

variable {G : Type*} [Group G] {a : Fin 4 → G}

/-- Extend prescribed generator values to all edges using the second region. -/
def assign (a : Fin 4 → G) (x y : ℕ) : G :=
  if link outer.nodes x y then evaluate a (outer.word x y) else 1

theorem assign_outer (a : Fin 4 → G) {x y : ℕ} (h : link outer.nodes x y = true) :
    assign a x y = evaluate a (outer.word x y) := ite_eq_left h

theorem assign_first (ha : Relations a) {x y : ℕ} (h : link first.piece x y = true) :
    assign a x y = 1 := by
  unfold assign
  split
  · rename_i e
    exact (outer_realizes.chart ha).unit e (forced_overlap h e)
  rfl

theorem assign_normal (i : Fin 40) (ha : Relations a) : Normal i (assign a) where
  refl x := ite_eq_right (fun h ↦ (Nat.lt_irrefl x) (link_iff.mp h).2.2.1)
  mul hxy hyz := by
    have hxz := link_trans hxy hyz
    rcases cover (link_iff.mp hxy).1 with hx | hx
    · have h := first_link hxy hx
      rw [assign_first ha h, assign_first ha (first_link hyz (link_iff.mp h).2.1),
        assign_first ha (first_link hxz hx), one_mul]
    have h := outer_link hxy hx
    have h' := outer_link hyz (link_iff.mp h).2.1
    rw [assign_outer a h, assign_outer a h', assign_outer a (link_trans h h')]
    exact (outer_realizes.chart ha).mul h h'
  unit he hm := by
    unfold assign
    split
    · rename_i h
      apply (outer_realizes.chart ha).unit h
      rw [Region.forced, (same_mark i h).mp hm, Bool.true_or]
    rfl

theorem assign_read (a : Fin 4 → G) : outer.read (assign a) = a := by
  funext k
  rw [Region.read, assign_outer a (outer_realizes.at_generator k).1,
    (outer_realizes.at_generator k).2, evaluate_gen, inv_inv]

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
