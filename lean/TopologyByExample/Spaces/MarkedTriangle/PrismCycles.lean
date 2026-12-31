/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.WallCycle

/-!
# Lifting three-cycles modulo an integer

A compact quotient has finitely many prism orbits, so invariant
wall sums always come from a chain. Lifting the periods of a
three-cycle now gives the required integral cycle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

theorem finite_prisms (fin : R.Cocompact) :
    letI := R.act 3; Finite (Orbits G (Cells t u 3)) := by
  let _ := R.act 3
  obtain ⟨S, hs, r⟩ := fin
  let l (a : C₄ t u × Fin 3) := i12 (edge a.1.1 a.2) a.1.2
  let k (a : C₄ t u × Fin 3) := i21 a.1.1 (edge a.1.2 a.2)
  have H := hs.prod (Set.finite_univ (α := Fin 3))
  refine finite_orbits G ⟨_, (H.image l).union (H.image k), ?_⟩
  rintro (⟨x, e⟩ | ⟨e, y⟩)
  · induction e using edge_cases with
    | h d i =>
      obtain ⟨⟨a, b⟩, ha, g, hg⟩ := r (x, d.val)
      refine ⟨k ((a, b), i), Or.inr ⟨_, ⟨ha, Set.mem_univ i⟩, rfl⟩, g, ?_⟩
      change i21 ((R.a g).val * a) (tr₁ (R.b g) (edge b i)) = i21 x (edge d.val i)
      rw [tr₁_edge]
      exact congrArg (fun q : C₄ t u ↦ i21 q.1 (edge q.2 i)) hg
  · induction e using edge_cases with
    | h d i =>
      obtain ⟨⟨a, b⟩, ha, g, hg⟩ := r (d.val, y)
      refine ⟨l ((a, b), i), Or.inl ⟨_, ⟨ha, Set.mem_univ i⟩, rfl⟩, g, ?_⟩
      change i12 (tr₁ (R.a g) (edge a i)) ((R.b g).val * b) = i12 (edge d.val i) y
      rw [tr₁_edge]
      exact congrArg (fun q : C₄ t u ↦ i12 (edge q.1 i) q.2) hg

theorem lift_cycle (ht : ∀ i, orderOf (t.rot i) = t.n i)
    (hu : ∀ j, orderOf (u.rot j) = u.n j) (fin : R.Cocompact) (lift : LiftsPeriods G)
    {m : ℕ} (z : Ch (C₃ t u)) (h : ∀ v, (R.read 2 (D₃ t u z) v : ZMod m) = 0) :
    ∃ y : Ch (C₃ t u), R.projectCells 2 (D₃ t u y) = 0 ∧
      ∀ v, (R.read 3 y v : ZMod m) = R.read 3 z v := by
  let F := R.weights ht hu z h
  have hf (g e y) : F.fst (tr₁ (R.a g) e) ((R.b g).val * y) = F.fst e y :=
    congrArg (fun a : ℤ ↦ (a : ZMod m)) (R.read_invariant 3 z g (i12 e y))
  have hs (g x e) : F.snd ((R.a g).val * x) (tr₁ (R.b g) e) = F.snd x e :=
    congrArg (fun a : ℤ ↦ (a : ZMod m)) (R.read_invariant 3 z g (i21 x e))
  obtain ⟨f, inv, left, right⟩ := R.lift_walls lift F hf hs
  let _ := R.act 3
  have := R.finite_prisms fin
  obtain ⟨y, hy⟩ := lift_invariant G (S := Cells t u 3) (m := 0) (fun v ↦ (wall f v : ZMod 0))
    fun g v ↦ congrArg (fun a : ℤ ↦ (a : ZMod 0)) (inv g v)
  have read (v) : R.read 3 y v = wall f v := hy v
  refine ⟨y, R.wall_cycle ht hu f y read, fun v ↦ ?_⟩
  rw [read]
  rcases v with ⟨x, e⟩ | ⟨e, w⟩
  · exact right x e
  · exact left e w

end TopologyByExample.TriangleGroups.Dual.Diagram
