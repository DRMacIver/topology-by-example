/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Lattice

/-!
# Loops from covering translations

A path from a vertex to a translate projects to a cycle on the
surface. Its homology class depends only on the translation:
exactness upstairs handles changes of the path and translating
a connecting path handles changes of the starting vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t)

theorem class_eq {a b : Ch (Edge t)} {z w : L.Z}
    (hz : descend L.K a = L.inc z) (hw : descend L.K b = L.inc w)
    (he : d₁ t a = d₁ t b) : L.π z = L.π w := by
  obtain ⟨c, hc⟩ := fill_edge (a - b) (by rw [map_sub, he, sub_self])
  rw [← sub_eq_zero, ← map_sub, π_zero]
  refine ⟨descend L.K c, L.Z.subtype_injective ?_⟩
  change L.inc _ = L.inc _
  rw [inc_bound, sides_proj, hc, map_sub, hz, hw, map_sub]

theorem path_exists (k : L.K) (v : Vertex t) :
    ∃ x, d₁ t x = atom (k • v) - atom v := by
  obtain ⟨a, ha⟩ := fill_vertex (k • v)
  obtain ⟨b, hb⟩ := fill_vertex v
  exact ⟨a - b, by rw [map_sub, ha, hb, sub_sub_sub_cancel_right]⟩

/-- An integral path chain between a vertex and a translate. -/
def walk (k : L.K) (v : Vertex t) : Ch (Edge t) := (L.path_exists k v).choose

theorem walk_ends (k v) : d₁ t (L.walk k v) = atom (k • v) - atom v :=
  (L.path_exists k v).choose_spec

/-- The projected path is a cycle. -/
def circuit (k : L.K) (v : Vertex t) : L.Z :=
  ⟨descend L.K (L.walk k v), by
    rw [LinearMap.mem_ker, ends_proj, walk_ends, map_sub,
      ← push_atom (fun x ↦ k • x), descend_smul, sub_self]⟩

theorem walk_proj (k v) : descend L.K (L.walk k v) = L.inc (L.circuit k v) := rfl

/-- A covering transformation determines a first homology class. -/
def loop (k : L.K) : L.V := L.π (L.circuit k (origin t))

theorem path_class (k : L.K) (v : Vertex t) {a : Ch (Edge t)} {z : L.Z}
    (hz : descend L.K a = L.inc z) (he : d₁ t a = atom (k • v) - atom v) :
    L.π z = L.loop k := by
  obtain ⟨x, hx⟩ := fill_vertex v
  let b := a + x - push (k • ·) x
  have hb : descend L.K b = L.inc z := by
    unfold b
    rw [map_sub, map_add, descend_smul, add_sub_cancel_right, hz]
  apply L.class_eq hb (L.walk_proj k (origin t))
  have ht : d₁ t (push (k • ·) x) = push (k • ·) (d₁ t x) := tr_d₁ k.val x
  unfold b
  rw [map_sub, map_add, ht, he, hx, map_sub, push_atom, push_atom, walk_ends]
  abel

theorem loop_mul (k l : L.K) : L.loop (k * l) = L.loop k + L.loop l := by
  unfold loop
  rw [← map_add]
  symm
  apply L.path_class (k * l) (origin t)
    (a := L.walk k (origin t) + push (k • ·) (L.walk l (origin t)))
  · rw [map_add, descend_smul, walk_proj, walk_proj, map_add]
  have ht (x) : d₁ t (push (k • ·) x) = push (k • ·) (d₁ t x) := tr_d₁ k.val x
  rw [map_add, ht, walk_ends, walk_ends, map_sub, push_atom, push_atom, mul_smul]
  abel

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
