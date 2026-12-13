/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.CoverTower

/-!
# Test graphs for a tower of covers

A graph consisting of two disjoint eight-cycles joined by a path of length two
already obstructs circle-likeness. The finite lifting argument works over any
test graph. An edge can be lifted starting in a specified nonempty part of a
vertex fiber provided that part is invariant under moves inside the fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- Every finite connected graph receives a connected epimorphism from a stage. -/
theorem Tower.test_graph {T : Tower} (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (B : Graph) : ∃ n, Nonempty (CEpi (T.obj n) B) := by
  let a : (T.obj 0).V := Classical.arbitrary _
  let f : CEpi B (T.obj 0) := {
    f := fun _ ↦ a
    onto := fun b ↦ ⟨Classical.arbitrary _, h0.elim a b⟩
    hom := fun _ ↦ (T.obj 0).refl a
    lift := fun b c _ ↦ ⟨Classical.arbitrary _, Classical.arbitrary _, h0.elim _ _,
      h0.elim _ _, B.refl _⟩
    fibers := fun _ P h a b _ _ ↦ B.conn P (fun x y ↦ h x y (h0.elim _ _) (h0.elim _ _)) a b }
  obtain ⟨n, -, g, -⟩ := hT 0 B f
  exact ⟨n, ⟨g⟩⟩

/-- Lifting over the composite of a covering and a connected epimorphism. -/
theorem Cover.lift_across {A B : Graph} (C : Cover A) (f : CEpi A B) {i j : B.V}
    (hij : B.adj i j) (P : C.E.V → Prop) (hp : ∃ x, f (C x) = i ∧ P x)
    (hc : ∀ x y, f (C x) = i → f (C y) = i → C.E.adj x y → (P x ↔ P y)) :
    ∃ x y, P x ∧ f (C x) = i ∧ f (C y) = j ∧ C.E.adj x y := by
  let Q (u : A.V) := ∃ x, C x = u ∧ P x
  have step (u v : A.V) (hu : f u = i) (hv : f v = i) (h : A.adj u v) :
      Q u → Q v := by
    rintro ⟨x, rfl, hx⟩
    obtain ⟨y, ⟨hxy, hy⟩, -⟩ := C.lift x v h
    exact ⟨y, hy, (hc x y hu (hy.symm ▸ hv) hxy).mp hx⟩
  obtain ⟨a, ha, hpa⟩ := hp
  obtain ⟨u, v, hu, hv, huv⟩ := f.lift i j hij
  have hqu := (f.fibers i Q (fun b c hb hc hbc ↦
    ⟨step b c hb hc hbc, step c b hc hb (A.symm hbc)⟩) _ _ ha hu).mp ⟨a, rfl, hpa⟩
  obtain ⟨x, rfl, hx⟩ := hqu
  obtain ⟨y, ⟨hxy, rfl⟩, -⟩ := C.lift x v huv
  exact ⟨x, y, hx, hu, hv, hxy⟩

namespace Test

/-- The sign chooses a cycle. The extra vertex lies on the path between cycles. -/
abbrev Vertex := Option (Bool × Fin 8)

/-- Adjacency on a reflexive eight-cycle. -/
def next (i j : Fin 8) : Prop := i = j ∨ i + 1 = j ∨ j + 1 = i

/-- The extra vertex is joined to the origin of each cycle. -/
def linked : Vertex → Vertex → Prop
  | none, none => True
  | none, some (_, i) => i = 0
  | some (_, i), none => i = 0
  | some (b, i), some (b', j) => b = b' ∧ next i j

theorem linked_conn (P : Vertex → Prop)
    (h : ∀ x y, linked x y → (P x ↔ P y)) : ∀ x y, P x ↔ P y := by
  have root (x : Vertex) : P x ↔ P none := by
    rcases x with _ | ⟨b, i⟩
    · rfl
    induction i using Fin.induction with
    | zero => exact h _ _ (show (0 : Fin 8) = 0 from rfl)
    | succ i ih =>
      refine (h (some (b, i.succ)) (some (b, i.castSucc)) ⟨rfl, Or.inr (Or.inr ?_)⟩).trans ih
      exact (show ∀ j : Fin 7, j.castSucc + 1 = j.succ from by decide) i
  exact fun x y ↦ (root x).trans (root y).symm

/-- Two eight-cycles joined by a path of length two. -/
def graph : Graph where
  V := Vertex
  finite := inferInstance
  nonempty := inferInstance
  adj := linked
  refl := by
    rintro (_ | ⟨_, _⟩)
    · trivial
    · exact ⟨rfl, Or.inl rfl⟩
  symm := by
    rintro (_ | ⟨b, i⟩) (_ | ⟨c, j⟩) h
    · trivial
    · exact h
    · exact h
    · exact ⟨h.1.symm, h.2.imp Eq.symm Or.symm⟩
  conn := linked_conn

/-- A vertex of one of the two cycles. -/
def node (b : Bool) (i : Fin 8) : graph.V := some (b, i)

theorem across (i j : Fin 8) : ¬graph.adj (node false i) (node true j) :=
  fun h ↦ Bool.false_ne_true h.1

theorem neighbors (b : Bool) (i : Fin 8) :
    ∃ j k, graph.adj (node b i) (node b j) ∧ graph.adj (node b i) (node b k) ∧
      ¬graph.adj (node b j) (node b k) := by
  refine ⟨i + 1, i - 1, ⟨rfl, Or.inr (Or.inl rfl)⟩,
    ⟨rfl, Or.inr (Or.inr (sub_add_cancel _ _))⟩, fun h ↦ ?_⟩
  exact (show ∀ i : Fin 8, ¬next (i + 1) (i - 1) from by unfold next; decide) i h.2

end Test

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
