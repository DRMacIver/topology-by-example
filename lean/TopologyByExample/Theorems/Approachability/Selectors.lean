/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Parameters

/-!
# Selecting prescribed tuples at an earlier level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {L : Type} [LinearOrder L] {M : Frame (Record L)}

theorem Record.flat_coords (p : List (Record L)) :
    (p.flatMap coords).map mark = p.flatMap points := by
  rw [List.map_flatMap]; rfl

theorem Record.flat_inside {a : L} {p : List (Record L)} (h : Inside (Iio (mark a)) p) :
    Inside (Iio a) (p.flatMap coords) := by
  intro i hi
  obtain ⟨x, hx, hi⟩ := List.mem_flatMap.mp hi
  exact mark_lt_mark.mp (points_below (h _ hx) _ (List.mem_map_of_mem hi))

theorem Expr.consts {A T : Type} (p : List T) :
    ∃ l : List (A → T), ∀ a, values l a = p := by
  refine ⟨p.map (fun x _ ↦ x), fun a ↦ ?_⟩
  simp [values, Function.comp_def]

/-- A single query can pick out a given finite list using just ordinal
parameters from the same stage. -/
theorem Describes.pick (h : Describes M) (p : List (Record L)) :
    ∃ q : Query, ∀ w : List (Record L), w.length = p.length →
      (q.eval M (w ++ p.flatMap Record.points) ↔ w = p) := by
  let A := {w : List (Record L) // w.length = p.length}
  obtain ⟨v, hv, he⟩ := coordinates (f := fun a : A ↦ a.val) (fun a ↦ a.property)
  obtain ⟨l, hl⟩ := consts (A := A) (p.flatMap Record.points)
  obtain ⟨q, hq⟩ := h.list (v := v ++ l) (u := v) (by simp) p hv (by simp) hl
  exact ⟨q, fun w hw ↦ by simpa only [values_append, he, hl] using hq ⟨w, hw⟩⟩

/-- A query with extra parameters can be represented by one with only
ordinal parameters. -/
theorem Describes.abstract (h : Describes M) (n : ℕ) (q : Query)
    {p : List (Record L)} (hp : Inside M.carrier p) :
    ∃ r : Query, ∀ w : List (Record L), w.length = n →
      (r.eval M (w ++ p.flatMap Record.points) ↔ q.eval M (w ++ p)) := by
  let A := {w : List (Record L) // w.length = n}
  obtain ⟨v, _, he⟩ := coordinates (f := fun a : A ↦ a.val) (fun a ↦ a.property)
  obtain ⟨l, hl⟩ := consts (A := A) (p.flatMap Record.points)
  have hR : Reads (fun _ ↦ M) (v ++ l) (fun a ↦ ∃ z : List (Record L),
      z.length = p.length ∧ Inside M.carrier z ∧ z = p ∧ q.eval M (a.val ++ z)) := by
    apply read_exs
    intro B f u w hf hw hn _
    have h1 := h.list hw p hn (hf.sub (w := l) (by simp)) (fun b ↦ by rw [values_map, hl])
    have h2 : v.map (· ∘ f) ++ w ⊆ u := List.append_subset.mpr ⟨hf.sub (by simp), hw⟩
    exact h1.and ((read_query q h2).congr fun _ ↦ by rw [values_append, values_map, he])
  obtain ⟨r, hr⟩ := hR
  refine ⟨r, fun w hw ↦ ?_⟩
  simpa [values_append, he, hl, hp] using hr ⟨w, hw⟩

end TopologyByExample.Approachability
