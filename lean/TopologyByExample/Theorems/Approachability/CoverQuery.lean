/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.OrdinalCodes
public import TopologyByExample.Theorems.Approachability.ElementaryWitness

/-!
# Reading the range of a coded map on ordinal keys

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

omit [WellFoundedLT L] in
theorem mem_keys_iff {x : Record L} :
    x ∈ keys m ↔ (∃ y, x = mark y) ∧ x < mark m := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨⟨_, rfl⟩, mark_lt_mark.mpr hy⟩
  · rintro ⟨⟨y, rfl⟩, hy⟩
    exact ⟨y, mark_lt_mark.mp hy, rfl⟩

variable {A : Type} {v w : List (A → Record L)} {x : A → Record L}

omit [WellFoundedLT L] in
theorem read_keys (f : Table L) (g : L) (hm : (fun _ : A ↦ mark m) ∈ v) (hx : x ∈ v) :
    Reads (fun _ ↦ prior f g) v (fun i ↦ x i ∈ keys m) :=
  ((read_marker (f := f) (a := fun _ ↦ g) hx).and (read_lt hx hm)).congr fun _ ↦
    mem_keys_iff.symm

omit [WellFoundedLT L] in
theorem read_covered {p : List (Record L)} (f : Table L) (q : Query) (h : m < g)
    (hm : (fun _ : A ↦ mark m) ∈ v) (hx : x ∈ v) (hp : constants A p ⊆ v) :
    Reads (fun _ ↦ prior f g) v (fun i ↦
      ∃ y ∈ keys m, q.eval (prior f g) (y :: x i :: p)) := by
  let M := prior f g
  let P (i : A) y := y ∈ keys m ∧ q.eval M (y :: x i :: p)
  have he : Reads (fun _ ↦ M) v (fun i ↦ ∃ y ∈ M.carrier, P i y) := by
    apply read_exists (R := P)
    intro B u r y e hy _
    have hm' : (fun _ : B ↦ mark m) ∈ r := e.mem hm
    have hs : y :: (x ∘ u) :: constants B p ⊆ r :=
      List.cons_subset.mpr ⟨hy, List.cons_subset.mpr ⟨e.mem hx, constants_lift hp e⟩⟩
    exact (read_keys f g hm' hy).and ((read_query q hs).congr fun _ ↦ by
      rw [values_cons, values_cons, values_constants]; rfl)
  exact he.congr fun _ ↦ ⟨fun ⟨y, _, hy, hq⟩ ↦ ⟨_, hy, hq⟩,
    fun ⟨y, hy, hq⟩ ↦ ⟨y, lt_of_le_of_lt (keys_below hy) (mark_lt_mark.mpr h), hy, hq⟩⟩

end TopologyByExample.Approachability
