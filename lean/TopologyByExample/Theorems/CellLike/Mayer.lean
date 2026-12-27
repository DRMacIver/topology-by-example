/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CoverSquare
public import TopologyByExample.Theorems.CellLike.Passage

/-!
# The connecting correspondence

We require the cocycle on the union to vanish on one piece.
This makes transgression of its primitive on the other piece
compatible with restriction to their intersection.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace CoverSquare

variable {X U V Y : SSet.{0}} {i : X ⟶ U} {j : X ⟶ V} {f : U ⟶ Y} {g : V ⟶ Y}
  {p q : ℕ} {x x' : H X} {y y' : H Y} {h : CoverSquare i j f g}

/-- Representatives for the reduced connecting homomorphism. -/
structure Link (_h : CoverSquare i j f g) (n : ℕ) (x : H X) (y : H Y) where
  /-- A representative on the union. -/
  a : Co Y
  /-- A primitive on the first piece. -/
  b : Co U
  union : Normal (n + 1) a
  piece : Normal n b
  cycle : d a = 0
  vanishes : pull g a = 0
  primitive : d b = pull f a
  start : cl (pull i b) = x
  finish : cl a = y
  reduced : n = 0 → x = 0

namespace Link

/-- Representatives for the zero pair. -/
def zero (h : CoverSquare i j f g) (p : ℕ) : h.Link p 0 0 where
  a := 0
  b := 0
  union := Normal.zero _
  piece := Normal.zero _
  cycle := map_zero _
  vanishes := map_zero _
  primitive := by rw [map_zero, map_zero]
  start := by rw [map_zero, map_zero]
  finish := map_zero _
  reduced _ := rfl

/-- Add two pairs of representatives. -/
def add (u : h.Link p x y) (v : h.Link p x' y') : h.Link p (x + x') (y + y') where
  a := u.a + v.a
  b := u.b + v.b
  union := u.union.add v.union
  piece := u.piece.add v.piece
  cycle := by rw [map_add, u.cycle, v.cycle, add_zero]
  vanishes := by rw [map_add, u.vanishes, v.vanishes, add_zero]
  primitive := by rw [map_add, u.primitive, v.primitive, map_add]
  start := by rw [map_add, map_add, u.start, v.start]
  finish := by rw [map_add, u.finish, v.finish]
  reduced e := by rw [u.reduced e, v.reduced e, add_zero]

variable (u : h.Link p x y)

theorem closed : d (pull i u.b) = 0 := by
  rw [d_pull, u.primitive, ← pull_comp, h.comm, pull_comp, u.vanishes, map_zero]

include u in
theorem source : Pure p x.val := u.start ▸ (u.piece.pull i).pure.on_cl

include u in
theorem target : Pure (p + 1) y.val := u.finish ▸ u.union.pure.on_cl

/-- The cochain transgression formula intertwines the connecting map with looping. -/
def word (w : SqWord (p + 1) (q + 1)) :
    h.Link q ((SqOp.loop (SqOp.ofWord w)).run x) ((SqOp.ofWord w).run y) where
  a := Iterated.total w.word u.a
  b := Iterated.lower w.word u.b
  union := by
    have e := Iterated.total_normal w.word u.union
    rwa [w.degree] at e
  piece := by
    have e := Iterated.lower_normal w.valid u.piece
    rwa [w.degree, Nat.add_sub_cancel] at e
  cycle := Iterated.total_cycle _ u.cycle
  vanishes := by rw [← Iterated.total_pull, u.vanishes, Iterated.total_zero]
  primitive := by rw [Iterated.d_lower, u.primitive, Iterated.total_pull]
  start := by rw [← Iterated.lower_pull, Iterated.cl_lower _ u.closed,
    u.start, SqOp.run_loop_word _ u.source]
  finish := by rw [Iterated.cl_total _ u.cycle, u.finish, SqOp.run_word, u.target.grade_eq]
  reduced e := by
    have hw := w.le
    rw [u.reduced (by omega), map_zero]

include u in
theorem action (a : SqOp (p + 1) (q + 1)) :
    Nonempty (h.Link q ((SqOp.loop a).run x) (a.run y)) := by
  induction a using SqOp.induction_on with
  | zero => rw [SqOp.run_zero, map_zero, SqOp.run_zero]; exact ⟨zero _ _⟩
  | word w => exact ⟨u.word w⟩
  | add a b ha hb =>
    rw [SqOp.run_add, map_add, SqOp.run_add]
    exact ⟨ha.some.add hb.some⟩

end Link

end CoverSquare

end TopologyByExample.CellLike
