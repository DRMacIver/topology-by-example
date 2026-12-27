/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TwoSheets

/-!
# Cochain coordinates for a distinguished double cover

The values over the two lifts of a simplex are u and u+v. Expressing
the second coordinate by a cup product with the sheet cochain makes
the differential a triangular matrix of cochain operators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E : SSet.{0}} {n : ℕ} {f : E ⟶ B} {b : Co E} {a : Co B}

namespace TwoSheets

/-- Cochain with base coefficients u and v. -/
def expand (f : E ⟶ B) (b : Co E) (u v : Co B) : Co E :=
  pull f u + cup (pull f v) b

theorem expand_zero (u : Co B) : expand f b u 0 = pull f u := by
  rw [expand, map_zero, map_zero, LinearMap.zero_apply, add_zero]

theorem expand_add (u v w : Co B) :
    expand f b (u + w) v = expand f b u v + pull f w := by
  rw [expand, map_add, add_right_comm]
  rfl

theorem d_expand (h : d b = pull f a) (u v : Co B) :
    d (expand f b u v) = expand f b (d u + cup v a) (d v) := by
  rw [expand, map_add, d_pull, d_cup, d_pull, h, cup_pull, expand, map_add, add_comm
    (cup (pull f (d v)) b), add_assoc]

variable (h : TwoSheets f b)

/-- Read a cochain on the specified sheet. -/
def read (r : F) (c : Co E) : Co B :=
  fun x ↦ c (.mk (h.unique x.simplex r).choose)

theorem read_pure {c : Co E} (hc : Pure n c) (r : F) : Pure n (h.read r c) :=
  fun _ hx ↦ hc _ hx

theorem read_apply (y : E _⦋n⦌) (c : Co E) :
    h.read (lastValue b y) c (.mk (f.app _ y)) = c (.mk y) := by
  unfold read
  exact congrArg (fun z : E _⦋n⦌ ↦ c (.mk z))
    ((h.unique (f.app _ y) (lastValue b y)).choose_spec.2 y ⟨rfl, rfl⟩).symm

theorem read_expand (r : F) (u v : Co B) (x : B.S) :
    h.read r (expand f b u v) x = u x + v x * r := by
  obtain ⟨n, x, rfl⟩ := x.mk_surjective
  let e := h.unique x r
  change expand f b u v (.mk e.choose) = _
  rw [expand, Pi.add_apply, lastValue_cup h.pure, pull_mk, pull_mk,
    e.choose_spec.1.1, e.choose_spec.1.2]

include h in
theorem expand_inj {u v w z : Co B} (he : expand f b u v = expand f b w z) :
    u = w ∧ v = z := by
  have hz (r : F) (x : B.S) := congrFun (congrArg (h.read r) he) x
  have hu : u = w := by
    funext x
    simpa only [h.read_expand, mul_zero, add_zero] using hz 0 x
  refine ⟨hu, funext fun x ↦ ?_⟩
  simpa only [h.read_expand, mul_one, hu, add_right_inj] using hz 1 x

theorem decompose (c : Co E) :
    expand f b (h.read 0 c) (h.read 0 c + h.read 1 c) = c := by
  funext y
  obtain ⟨n, y, rfl⟩ := y.mk_surjective
  rw [expand, Pi.add_apply, lastValue_cup h.pure, pull_mk, pull_mk, Pi.add_apply,
    ← h.read_apply y c]
  rcases F_cases (lastValue b y) with he | he
  · rw [he, mul_zero, add_zero]
  · rw [he, mul_one, cancel_left]

include h in
theorem unique_components {u v : Co B} {x : Co B} (hb : d b = pull f a)
    (he : d (expand f b u v) = pull f x) : d u + cup v a = x ∧ d v = 0 := by
  rw [d_expand hb, ← expand_zero (b := b)] at he
  exact h.expand_inj he

end TwoSheets

end TopologyByExample.CellLike
