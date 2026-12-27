/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.AtomicQueries

/-!
# Quantification over a fixed tag at the top level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A : Type} [LinearOrder L]

/-- A single record with prescribed parameters written as a word of markers. -/
structure Decoded (a : L) (k : Tag) (w : List (Record L)) (x : Record L) : Prop where
  level : x.level = a
  tag : x.tag = k
  args : w = x.args.map mark

theorem Decoded.exists_record (a : L) (k : Tag) {w : List (Record L)}
    (hi : Inside (Iio (mark a)) w) (hm : ∀ t ∈ w, ∃ j, t = mark j) :
    ∃ x, Decoded a k w x := by
  have hh (t) (ht : t ∈ w) : ∃ j ∈ Iio a, mark j = t := by
    obtain ⟨j, rfl⟩ := hm t ht
    exact ⟨_, mark_lt_mark.mp (hi _ ht), rfl⟩
  obtain ⟨l, hl, rfl⟩ := list_preimage hh
  exact ⟨make a k l hl, rfl, rfl, rfl⟩

theorem Decoded.unique {a : L} {k w x y} (h : Decoded a k w x) (g : Decoded a k w y) :
    x = y :=
  Record.ext (h.level.trans g.level.symm) (h.tag.trans g.tag.symm)
    (List.map_injective_iff.mpr mark_strict.injective (h.args.symm.trans g.args))

theorem Decoded.markers {a : L} {k w x} (h : Decoded a k w x) :
    ∀ t ∈ w, ∃ j, t = mark j := by
  intro t ht
  rw [h.args] at ht
  obtain ⟨j, _, rfl⟩ := List.mem_map.mp ht
  exact ⟨j, rfl⟩

variable {f : Table L} {a : A → L} {v p : List (A → Record L)} {R : A → Record L → Prop}

/-- The induction hypothesis for a predicate of one additional variable.
The assignment may be reindexed and the context extended. -/
def Each (f : Table L) (a : A → L) (v : List (A → Record L))
    (R : A → Record L → Prop) : Prop :=
  ∀ {B : Type} (g : B → A) (u) (y : B → Record L), Extends v g u →
    Described (a ∘ g) u y → Reads (Before f (a ∘ g)) u (fun b ↦ R (g b) (y b))

theorem Each.read_decoded (h : Each f a v R) (k : Tag)
    (hp : p ⊆ v) (hi : ∀ i, Inside (Iio (mark (a i))) (values p i)) :
    Reads (Before f a) v (fun i ↦ ∃ t, Decoded (a i) k (values p i) t ∧ R i t) := by
  let P (i : A) := ∀ t ∈ values p i, ∃ j, t = mark j
  let B := Subtype P
  let g : B → A := Subtype.val
  have hh (i : B) := Decoded.exists_record _ k (hi i) i.property
  choose x hx using hh
  let u := v.map (· ∘ g)
  have e : Extends v g u := List.Subset.refl _
  have hd : AtLevel (a ∘ g) k (p.map (· ∘ g)) x :=
    ⟨fun i ↦ (hx i).level, fun i ↦ (hx i).tag,
      fun i ↦ (values_map _ _ _).trans (hx i).args⟩
  let Q (i) := ∃ t, Decoded (a i) k (values p i) t ∧ R i t
  have hr : Reads ((Before f a) ∘ g) u (Q ∘ g) := by
    apply (h g u x e (.top (e.sub hp) hd)).congr
    intro i
    exact ⟨fun hr ↦ ⟨_, hx i, hr⟩, fun ⟨_, ht, hr⟩ ↦ ht.unique (hx i) ▸ hr⟩
  exact ((read_markers (f := f) (a := a) hp).guard (Q := Q) hr).congr
    fun _ ↦ and_iff_right_of_imp fun ⟨_, ht, _⟩ ↦ ht.markers

theorem Each.read_tag (h : Each f a v R) (k : Tag) :
    Reads (Before f a) v (fun i ↦ ∃ t : Record L, t.level = a i ∧ t.tag = k ∧ R i t) := by
  let Q (i) (w) := ∃ t, Decoded (a i) k w t ∧ R i t
  have hh (n : ℕ) : Reads (Before f a) v (fun i ↦ ∃ w : List (Record L),
      w.length = n ∧ Inside (Iio (mark (a i))) w ∧ Q i w) := by
    apply read_exs n (R := Q)
    intro B g u w e hw _ hi
    have h' : Each f (a ∘ g) u (fun b ↦ R (g b)) :=
      fun _ _ x he hd ↦ h _ _ x (e.trans he) hd
    exact h'.read_decoded k hw hi
  apply (read_some hh).congr
  intro i
  constructor
  · rintro ⟨n, w, _, _, t, hd, hr⟩
    exact ⟨t, hd.level, hd.tag, hr⟩
  · rintro ⟨t, ht, he, hr⟩
    refine ⟨_, t.args.map mark, rfl, ?_, t, ⟨ht, he, rfl⟩, hr⟩
    rintro _ hx
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
    exact mark_lt_mark.mpr (WithBot.coe_lt_coe.mp ((t.valid j hj).trans_eq ht))

end TopologyByExample.Approachability
