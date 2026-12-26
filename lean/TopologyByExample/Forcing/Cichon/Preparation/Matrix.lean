/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Instructions
public import TopologyByExample.Forcing.Cichon.Bookkeeping.MatrixCCC

/-!
# The preparatory matrix

There is a copy of every instruction at every round and row. Its tag chooses
a bookkeeping slot. The finite-support recursion sees all earlier rounds at
rows no higher than its own. First prove ccc without using surjectivity of
the tag enumeration. Counting the resulting names then justifies every use
of the enumeration, including in the full eventual-difference tasks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Construction

open Thinning

variable {p : Targets.{u} 4} (h : Heights p)

/-- A single coordinate. The job and tag have no effect on dependencies. -/
@[ext]
structure Index where
  /-- The round of the iteration. -/
  time : (h.hi 3).ord.ToType
  /-- The row of first appearance. -/
  level : h.top.ord.ToType
  /-- The task index or a request for Cohen forcing. -/
  job : Option (Fin 4)
  /-- Choice of bookkeeping slot. -/
  tag : Tag h

/-- The geometry of the matrix. -/
def schedule : Schedule (Index h) (h.hi 3).ord.ToType h.top.ord.ToType :=
  ⟨Index.time, Index.level⟩

/-- The iteration of the four tasks and the Cohen coordinates. -/
def matrix : Engine (schedule h).layout (Letter (Tag h)) where
  program i := fun {_} =>
    instruction h (RO (Assignment (Index h) (Letter (Tag h)))) i.job i.tag

theorem at_index (i : Index h) :
    (matrix h).atStep i =
      instruction h ((matrix h).Val ((schedule h).layout.before i)) i.job i.tag := rfl

theorem ccc (s : Window (schedule h).layout) : BooleanCCC ((matrix h).Val s) :=
  (matrix h).matrix_ccc (fun i => instruction_linked h _ i.job i.tag) s

private theorem prod_bound {X Y : Type u} (hx : #X ≤ #(Tag h)) (hy : #Y ≤ #(Tag h)) :
    #(X × Y) ≤ #(Tag h) := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le (tag_infinite h) hx hy

theorem mk_index : #(Index h) ≤ #(Tag h) := by
  let c (i : Index h) := (i.time, i.level, i.tag, (ULift.up i.job : ULift.{u} (Option (Fin 4))))
  have hi : Function.Injective c := by
    intro i j he
    dsimp only [c] at he
    simp only [Prod.mk.injEq, ULift.up.injEq] at he
    exact Index.ext he.1 he.2.1 he.2.2.2 he.2.2.1
  refine (mk_le_of_injective hi).trans
    (prod_bound h ?_ (prod_bound h ?_ (prod_bound h le_rfl ?_)))
  · rw [mk_ord_toType]
    exact (h.below 3).le.trans (tag_large h)
  · rw [mk_ord_toType]
    exact tag_large h
  · exact mk_le_aleph0.trans (tag_infinite h)

theorem mk_pos (s : Window (schedule h).layout) : #((matrix h).Pos s) ≤ 2 ^ h.top := by
  apply mk_assignment_le (uncountable_top h)
  · exact (mk_index h).trans (mk_tag h).le
  · exact (Letter.mk_le (tag_infinite h)).trans (mk_tag h).le

theorem names_fit (s : Window (schedule h).layout) :
    #(RealName ((matrix h).Val s)) ≤ #(Tag h) :=
  (mk_realName_le (uncountable_top h) (ccc h s) (mk_pos h s)).trans (mk_tag h).ge

theorem preserves {κ : Cardinal.{u}} (j : Fin 4) (hj : j ≤ 1) (hκ : h.hi j ≤ κ)
    (i : Index h) : ((matrix h).atStep i).Preserves κ (decide (j = 1)) := by
  rw [at_index]
  exact instruction_preserves h (names_fit h _) j hj hκ _ _

theorem converges {κ : Cardinal.{u}} (hκ : h.hi 2 ≤ κ) (i : Index h) :
    ((matrix h).atStep i).Converges κ := by
  rw [at_index]
  exact instruction_converges h (names_fit h _) hκ _ _

end TopologyByExample.Forcing.Preparation.Construction
