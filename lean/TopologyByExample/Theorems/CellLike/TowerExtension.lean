/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TowerMaps

/-!
# Extension over an acyclic ambient space

At the first stage the discrepancy is zero in cohomology.
Thereafter exactness supplies a realization one stage back
whose image is the discrepancy. Adjusting by this realization
preserves all the earlier choices.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams.Tower

open Generators

variable {m : ℕ} (T : Tower m)

/-- Fibre coordinates of the initial stage. -/
def start : Coordinates (toPoint (T.E 0)) (diagonal m 0) :=
  initialCoord T.initial.coord (fun j ↦ T.positive.trans_le (diagonal_starts m 0 j))

theorem start_restricts : T.start.Restricts (T.level 0).A (incoming m 0 0) :=
  T.initial.source.restricts _

/-- Fibre coordinates of a successor stage. -/
def coords (i : ℕ) : Coordinates (T.proj i) (source m i).loop :=
  (T.bond i).extension.coordinates
    (fun j ↦ T.positive.trans_le ((source_starts m i).loop j)) (Sphere.point m)
    (T.unique_vertex i)

theorem defines (i : ℕ) : (T.coords i).Defines (T.level i).A :=
  (T.bond i).extension.defines _ _ _

theorem restricts (i : ℕ) :
    (T.coords i).Restricts (T.level (i + 1)).A (incoming m i (i + 1)).loop :=
  (T.bond i).along.restricts _ _ _

theorem restricts_next (i : ℕ) :
    (T.coords i).Restricts (T.level (i + 1)).A (incoming m (i + 1) (i + 1)) :=
  T.restricts i

variable {T} {X B Z : SSet.{0}} {e : X ⟶ B} [Mono e]
  (hb : Acyclic B) (hx : Resolves X) (a : T.Assignment X)

/-- A single lift of the boundary data. -/
structure Attempt (e : X ⟶ B) (a : T.Assignment X) (i : ℕ) where
  /-- The lift at this stage. -/
  map : B ⟶ T.E i
  restrict : e ≫ map = a.atLevel i

include hb hx in
theorem first_extension : Nonempty (Attempt e a 0) := by
  obtain ⟨w, _⟩ := T.start.ext.lift_acyclic hb (toPoint B)
  have hw : a.atLevel 0 ≫ toPoint (T.E 0) = e ≫ w ≫ toPoint (T.E 0) := toPoint_unique _ _
  let U := T.start.obstruction hw
  have hk := T.start.kills hw hb T.start_restricts.value (a.vanishes 0)
  have hz := hx.vanish ((complex m).eventually_iter (eventuallyExact m) 0) U
    (U.based_of_start T.start.positive) hk
  obtain ⟨u, _, hu⟩ := T.start.zero hw (fun i ↦ hz _ ((diagonal m 0).gen i))
  exact ⟨⟨u, hu⟩⟩

include hb hx in
theorem successor (hm : 2 ≤ m) {i : ℕ} {f : T.E i ⟶ Z}
    {D : Coordinates f (diagonal m i)} (h : D.Restricts (T.level i).A (incoming m i i))
    (t : Attempt e a i) :
    ∃ w : Attempt e a (i + 1), (w.map ≫ T.proj i) ≫ f = t.map ≫ f := by
  obtain ⟨w, hw⟩ := (T.coords i).ext.lift_acyclic hb t.map
  have he : a.atLevel (i + 1) ≫ T.proj i = e ≫ w ≫ T.proj i := by
    rw [a.compatible, hw, t.restrict]
  let U := (T.coords i).obstruction he
  have hk := (T.coords i).kills he hb (T.restricts i).value (a.vanishes (i + 1))
  have hd := (complex m).eventually_iter (eventuallyExact m) i
  obtain ⟨G, _, hg⟩ := hx (stage m i).loop ((stage m i).eventually_loop hd) (i + 1) U
    (U.based_of_start (T.coords i).positive) hk
  have hp : (diagonal m i).Starts 2 := fun j ↦ hm.trans (diagonal_starts m i j)
  obtain ⟨w', hw', ha⟩ := Coordinates.adjust hp hb h (T.defines i) he G hg
  exact ⟨⟨w', ha⟩, by rw [← hw]; exact hw'⟩

end Adams.Tower

end TopologyByExample.CellLike
