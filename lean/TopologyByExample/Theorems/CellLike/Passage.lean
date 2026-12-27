/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LowerDegree
public import TopologyByExample.Theorems.CellLike.Down

/-!
# Transgression along a chosen product over the base

Keep a representative on the base, its primitive on the total
space and a representative on the fibre. In addition to the
usual trace requirement, the primitive restricts on the chosen
product exactly to the fibre representative. The data pass through
all the operations, with the corresponding operation on the fibre
obtained by looping.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {S B E X : SSet.{0}} {f : E ⟶ B}

/-- A represented transgression with prescribed pullback on a product. -/
structure Passage (C : Charts f X) (ρ : S ⊗ X ⟶ E) (p : ℕ) (x : H B) (y : H X) where
  /-- The base representative. -/
  a : Co B
  /-- The total primitive. -/
  b : Co E
  /-- The fibre representative. -/
  c : Co X
  base : Normal (p + 1) a
  extension : Normal p b
  fibre : Normal p c
  closed : d a = 0
  cycle : d c = 0
  differential : d b = pull f a
  trace : Trace C b c
  along : pull ρ b = pull (snd S X) c
  source : cl a = x
  target : cl c = y

namespace Passage

variable {C : Charts f X} {ρ : S ⊗ X ⟶ E} {p q : ℕ} {x x' : H B} {y y' : H X}

/-- Zero passage. -/
def zero (C : Charts f X) (ρ : S ⊗ X ⟶ E) (p : ℕ) : Passage C ρ p 0 0 where
  a := 0
  b := 0
  c := 0
  base := Normal.zero _
  extension := Normal.zero _
  fibre := Normal.zero _
  closed := map_zero _
  cycle := map_zero _
  differential := by rw [map_zero, map_zero]
  trace _ _ _ := map_zero _
  along := by rw [map_zero, map_zero]
  source := map_zero _
  target := map_zero _

/-- Add two represented transgressions. -/
def add (u : Passage C ρ p x y) (v : Passage C ρ p x' y') :
    Passage C ρ p (x + x') (y + y') where
  a := u.a + v.a
  b := u.b + v.b
  c := u.c + v.c
  base := u.base.add v.base
  extension := u.extension.add v.extension
  fibre := u.fibre.add v.fibre
  closed := by rw [map_add, u.closed, v.closed, add_zero]
  cycle := by rw [map_add, u.cycle, v.cycle, add_zero]
  differential := by rw [map_add, u.differential, v.differential, map_add]
  trace := u.trace.add v.trace
  along := by rw [map_add, u.along, v.along, map_add]
  source := by rw [map_add, u.source, v.source]
  target := by rw [map_add, u.target, v.target]

variable (u : Passage C ρ p x y)

include u in
theorem pure_source : Pure (p + 1) x.val := u.source ▸ u.base.pure.on_cl

include u in
theorem pure_target : Pure p y.val := u.target ▸ u.fibre.pure.on_cl

/-- Apply a word to the base and its descent to the fibre. -/
def word (w : SqWord (p + 1) (q + 1)) : Passage C ρ q
    ((SqOp.ofWord w).run x) ((SqOp.loop (SqOp.ofWord w)).run y) where
  a := Iterated.total w.word u.a
  b := Iterated.lower w.word u.b
  c := Iterated.lower w.word u.c
  base := by
    have h := Iterated.total_normal w.word u.base
    rwa [w.degree] at h
  extension := by
    have h := Iterated.lower_normal w.valid u.extension
    rwa [w.degree, Nat.add_sub_cancel] at h
  fibre := by
    have h := Iterated.lower_normal w.valid u.fibre
    rwa [w.degree, Nat.add_sub_cancel] at h
  closed := Iterated.total_cycle _ u.closed
  cycle := Iterated.lower_cycle _ u.cycle
  differential := by rw [Iterated.d_lower, u.differential, Iterated.total_pull]
  trace := Iterated.lower_trace u.trace _
  along := by rw [← Iterated.lower_pull, u.along, Iterated.lower_pull]
  source := by rw [Iterated.cl_total _ u.closed, u.source, SqOp.run_word,
    u.pure_source.grade_eq]
  target := by rw [Iterated.cl_lower _ u.cycle, u.target, SqOp.run_loop_word _ u.pure_target]

include u in
theorem action (a : SqOp (p + 1) (q + 1)) :
    Nonempty (Passage C ρ q (a.run x) ((SqOp.loop a).run y)) := by
  induction a using SqOp.induction_on with
  | zero => rw [SqOp.run_zero, map_zero, SqOp.run_zero]; exact ⟨zero _ _ _⟩
  | word w => exact ⟨u.word w⟩
  | add a b ha hb =>
    rw [SqOp.run_add, map_add, SqOp.run_add]
    exact ⟨ha.some.add hb.some⟩

set_option maxRecDepth 4096 in
private theorem run_down_succ (a : SqOp (p + 1) (q + 1)) (y : H X) :
    (SqOp.down (Nat.succ_pos p) a).run y = (SqOp.loop a).run y := rfl

theorem action_down (hp : 0 < p) (u : Passage C ρ (p - 1) x y) (a : SqOp p (q + 1)) :
    Nonempty (Passage C ρ q (a.run x) ((SqOp.down hp a).run y)) := by
  cases p with
  | zero => omega
  | succ p =>
    rw [run_down_succ]
    rw [Nat.succ_sub_one] at u
    exact u.action a

end Passage

end TopologyByExample.CellLike
