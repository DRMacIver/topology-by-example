/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# Chronological loop multiplication

Use the opposite group to read words from left to right. A choice
of paths from one point turns every path class into a based loop.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Path.Homotopic.Quotient

namespace TopologyByExample.PolygonCover

variable {X : Type*} [TopologicalSpace X] {a b c : X}

/-- Based loops up to homotopy, multiplied in order of traversal. -/
abbrev Loops (x : X) := (FundamentalGroup X x)ᵐᵒᵖ

/-- Path classes between two points. -/
abbrev Arc (x y : X) := Path.Homotopic.Quotient x y

/-- A loop as a group element. -/
def travel (p : Arc a a) : Loops a := MulOpposite.op (FundamentalGroup.fromPath p)

/-- The underlying path class of a group element. -/
def path (p : Loops a) : Arc a a := p.unop.toPath

theorem path_travel (p : Arc a a) : path (travel p) = p := rfl

theorem travel_path (p : Loops a) : travel (path p) = p := rfl

theorem travel_trans (p q : Arc a a) : travel (p.trans q) = travel p * travel q := rfl

theorem path_mul (p q : Loops a) : path (p * q) = (path p).trans (path q) := rfl

/-- Close a path by a pair of chosen paths from a basepoint. -/
def close {x : X} (l : Arc x a) (p : Arc a b) (r : Arc x b) : Loops x :=
  travel ((l.trans p).trans r.symm)

theorem close_mul {x : X} (l : Arc x a) (p : Arc a b) (r : Arc x b)
    (q : Arc b c) (t : Arc x c) :
    close l p r * close r q t = close l (p.trans q) t := by
  simp only [close, ← travel_trans, ← trans_assoc, trans_assoc (l.trans p) r.symm r,
    symm_trans, trans_refl]

theorem close_refl {x : X} (l : Arc x a) : close l (refl a) l = 1 := by
  rw [close, trans_refl, trans_symm]
  rfl

theorem map_trans {Y : Type*} [TopologicalSpace Y] (p : Arc a b) (q : Arc b c)
    (f : C(X, Y)) : (p.trans q).map f = (p.map f).trans (q.map f) := by
  obtain ⟨p, rfl⟩ := mk_surjective p
  obtain ⟨q, rfl⟩ := mk_surjective q
  rw [← mk_trans, ← mk_map, ← mk_map, ← mk_map, ← mk_trans, Path.map_trans]

theorem map_id (p : Arc a b) : p.map (ContinuousMap.id X) = p := by
  obtain ⟨p, rfl⟩ := mk_surjective p
  rfl

variable [PathConnectedSpace X] (x : X)

/-- A choice of path to each point, constant at the basepoint. -/
def whisker (y : X) : Arc x y := by
  classical
  exact if h : y = x then (refl x).cast rfl h else mk (PathConnectedSpace.somePath _ _)

theorem whisker_self : whisker x x = refl x := by
  simp [whisker]

/-- The endomorphism obtained by applying a self-map and closing
with the chosen path. -/
def induced (f : C(X, X)) : Loops x →* Loops x where
  toFun p := close (whisker x (f x)) ((path p).map f) (whisker x (f x))
  map_one' := close_refl _
  map_mul' p q := by rw [path_mul, map_trans, close_mul]

theorem induced_id : induced x (ContinuousMap.id X) = MonoidHom.id _ := by
  apply MonoidHom.ext
  intro p
  change close (whisker x x) ((path p).map (ContinuousMap.id X)) (whisker x x) = p
  unfold close
  rw [whisker_self, map_id]
  exact congrArg travel ((trans_refl _).trans (refl_trans (path p)))

end TopologyByExample.PolygonCover
