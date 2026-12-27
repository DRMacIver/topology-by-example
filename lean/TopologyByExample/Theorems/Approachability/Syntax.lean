/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Records
public import TopologyByExample.Theorems.Approachability.Connectives

/-!
# Reading the coordinates of records inside a stage

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

namespace Record

variable {L : Type} [LinearOrder L]

/-- List the level and the earlier parameters in that order. -/
def coords (t : Record L) : List L := WithBot.recBotCoe [] (fun a ↦ a :: t.args) t.level

/-- Represent ordinal coordinates by the corresponding markers. -/
def points (t : Record L) : List (Record L) := t.coords.map mark

/-- The name of the record's tag. -/
def name (t : Record L) : Label := naming.symm t.tag

/-- A record with the indicated syntax. -/
def make (a : L) (k : Tag) (l : List L) (h : Inside (Iio a) l) : Record L :=
  ⟨a, k, l, fun i hi ↦ WithBot.coe_lt_coe.mpr (h i hi)⟩

@[simp] theorem make_coords (a : L) (k : Tag) (l) (h : Inside (Iio a) l) :
    (make a k l h).coords = a :: l := rfl

@[simp] theorem base_coords (c : Label) : (base c : Record L).coords = [] := rfl

@[simp] theorem mark_coords (a : L) : (mark a).coords = [a] := rfl

theorem cases_record {P : Record L → Prop} (x : Record L)
    (hb : ∀ c, P (base c)) (hm : ∀ a k l h, P (make a k l h)) : P x := by
  obtain ⟨a, k, l, h⟩ := x
  cases a using WithBot.recBotCoe with
  | bot => rw [of_bot ⟨⊥, k, l, h⟩ rfl]; exact hb _
  | coe a => exact hm a k l (fun _ hx ↦ WithBot.coe_lt_coe.mp (h _ hx))

theorem coords_ext {x y : Record L} (h : x.tag = y.tag) (e : x.coords = y.coords) :
    x = y := by
  induction x using cases_record <;> induction y using cases_record <;>
    simp [coords, make, base] at h e ⊢ <;> grind

theorem points_ext {x y : Record L} (h : x.name = y.name) (e : x.points = y.points) :
    x = y :=
  coords_ext (naming.symm.injective h) (List.map_injective_iff.mpr mark_strict.injective e)

theorem points_below {x : Record L} {a : L} (hx : x < mark a) :
    Inside (Iio (mark a)) x.points := by
  induction x using cases_record with
  | hb => simp [points]
  | hm b k l hb =>
    have hba : b < a := WithBot.coe_lt_coe.mp (lt_mark_iff.mp hx)
    rw [points, make_coords, List.map_cons, inside_cons]
    refine ⟨mark_lt_mark.mpr hba, ?_⟩
    rintro _ hi
    obtain ⟨i, hli, rfl⟩ := List.mem_map.mp hi
    exact mark_lt_mark.mpr (lt_trans (hb i hli) hba)

/-- The arity of this relation records the number of coordinates. -/
def syntaxRel (w : List (Record L)) : Prop :=
  ∃ t, w = t :: base t.name :: t.points

@[simp] theorem syntax_iff {x : Record L} {c : Label} {u : List (Record L)} :
    syntaxRel (x :: base c :: u) ↔ x.name = c ∧ x.points = u := by
  simp [syntaxRel, base, eq_comm]

end Record

end TopologyByExample.Approachability
