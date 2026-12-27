/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TowerCoordinates

/-!
# Maps to all stages of a test

Every compatible assignment kills the next defining classes
in cohomology. On a simplicial set of dimension less than m
there is only one assignment. There is a designated assignment
on the m-sphere.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Generators.Crossing

variable {P : Generators} {B E S X : SSet.{0}} {f : E ⟶ B} {k : S ⟶ B} {A : P.Values B}

theorem vanishes (C : Crossing f A k) (hp : P.Starts 1) (u : X ⟶ B) (w : X ⟶ E)
    (h : w ≫ f = u) (n : ℕ) (x : P.V n) : act u (A.val n x) = 0 := by
  have he (i : P.I) : act u (A.gen.val i) = 0 := by
    have ha : cl (C.ext.a (retain i (hp i))) = A.gen.val i := C.base _
    rw [← ha, ← h, act_comp, act_cl _ (C.ext.closed.cycle _), ← C.ext.boundary,
      cl_d, map_zero]
  rw [A.formula, map_sum]
  exact Finset.sum_eq_zero fun i _ ↦ by rw [← SqOp.run_act, he, map_zero]

end Generators.Crossing

namespace Adams.Tower

variable {m : ℕ} (T : Tower m) {X Y : SSet.{0}}

/-- Space at level i. -/
abbrev E (i : ℕ) := (T.level i).space

/-- Forget the last set of primitives. -/
abbrev proj (i : ℕ) : T.E (i + 1) ⟶ T.E i := (T.bond i).map

/-- A compatible map to the whole tower. -/
structure Assignment (X : SSet.{0}) where
  /-- The map at each level. -/
  atLevel : ∀ i, X ⟶ T.E i
  compatible : ∀ i, atLevel (i + 1) ≫ T.proj i = atLevel i

/-- The assignment carried by the sphere. -/
def sphere : T.Assignment (Sphere m) where
  atLevel i := (T.level i).k
  compatible i := by
    rw [(T.bond i).lift]
    exact (T.bond i).extension.next_proj

variable {T}

/-- Map into the tower by precomposition. -/
def Assignment.pre (u : T.Assignment X) (f : Y ⟶ X) : T.Assignment Y where
  atLevel i := f ≫ u.atLevel i
  compatible i := by rw [Category.assoc, u.compatible]

theorem Assignment.ext {u v : T.Assignment X}
    (h : ∀ i, u.atLevel i = v.atLevel i) : u = v := by
  obtain ⟨x, _⟩ := u
  obtain ⟨y, _⟩ := v
  have he : x = y := funext h
  subst y
  rfl

theorem Assignment.vanishes (u : T.Assignment X) (i n : ℕ) (x : (source m i).V n) :
    act (u.atLevel i) ((T.level i).A.val n x) = 0 :=
  (T.bond i).extension.vanishes (fun j ↦ Nat.succ_le_succ (Nat.zero_le m) |>.trans
    (source_starts m i j)) _ _ (u.compatible i) n x

theorem unique_low (T : Tower m) [X.HasDimensionLT m] (i : ℕ) (u v : X ⟶ T.E i) :
    u = v := by
  induction i with
  | zero =>
    apply (cancel_mono T.initial.coord.hom).mp
    apply Classifier.ext_em
    intro j
    have hn := Classifier.normal (diagonal m 0).deg True j
    exact ((hn.pull _).above (diagonal_starts m 0 j)).trans
      ((hn.pull _).above (diagonal_starts m 0 j)).symm
  | succ i ih =>
    let D := (T.bond i).extension.ext
    apply D.ext (ih _ _)
    intro j
    have hn := D.normal j
    have hh := (source_starts m i).loop j
    exact ((hn.pull u).above hh).trans ((hn.pull v).above hh).symm

theorem unique_vertex (T : Tower m) (i : ℕ) (u v : Simplex 0 ⟶ T.E i) :
    u = v := by
  let _ := (Simplex 0).hasDimensionLT_of_le 1 m T.positive
  exact T.unique_low i u v

theorem Assignment.low [X.HasDimensionLT m] (u v : T.Assignment X) : u = v :=
  ext fun i ↦ T.unique_low i _ _

end Adams.Tower

end TopologyByExample.CellLike
