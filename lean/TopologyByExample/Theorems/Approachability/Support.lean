/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Copy
public import TopologyByExample.Theorems.Approachability.Representation

/-!
# Collapsing the coordinates of a record

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record

variable {L : Type} [LinearOrder L] {s t : Set L} {a : L} {k : Tag}
    {l : List L} {g : L → L}

/-- The substructure containing exactly the records built on the given ordinals. -/
def support (s : Set L) : Set (Record L) := {x | Inside s x.coords}

@[simp] theorem base_mem_support (c : Label) : base c ∈ support s := by simp [support]

@[simp] theorem mark_mem_support : mark a ∈ support s ↔ a ∈ s := by simp [support]

@[simp] theorem make_mem_support {hl : Inside (Iio a) l} :
    make a k l hl ∈ support s ↔ a ∈ s ∧ Inside s l := by simp [support]

open scoped Classical in
/-- Apply an ordinal map coordinatewise. Only records on which the
resulting syntax is valid will be used. -/
def shrink (g : L → L) (x : Record L) : Record L :=
  if h : ∀ a ∈ x.args.map g, (a : WithBot L) < x.level.map g then
    ⟨x.level.map g, x.tag, x.args.map g, h⟩
  else x

@[simp] theorem shrink_base (g : L → L) (c : Label) : shrink g (base c) = base c := by
  unfold shrink
  split <;> rfl

@[simp] theorem shrink_mark (g : L → L) (a : L) : shrink g (mark a) = mark (g a) := by
  unfold shrink
  rw [dite_eq_left (by simp [mark])]
  rfl

theorem Compression.args (h : Compression g s t) (ha : a ∈ s)
    (hl : Inside (Iio a) l) (hs : Inside s l) : Inside (Iio (g a)) (l.map g) :=
  (show Inside (s ∩ Iio a) l from fun x hx ↦ ⟨hs x hx, hl x hx⟩).map (h.below ha).maps

theorem Compression.shrink_make (h : Compression g s t) (ha : a ∈ s)
    (hl : Inside (Iio a) l) (hs : Inside s l) (k : Tag) :
    shrink g (make a k l hl) = make (g a) k (l.map g) (h.args ha hl hs) := by
  unfold shrink
  split
  · rfl
  · rename_i he
    exact (he (fun x hx ↦ WithBot.coe_lt_coe.mpr (h.args ha hl hs x hx))).elim

theorem Compression.shrink_strict (h : Compression g s t) :
    StrictMonoOn (shrink g) (support s) := by
  intro x hx y hy hxy
  induction x using cases_record with
  | hb c =>
    rw [shrink_base]
    induction y using cases_record with
    | hb d => rwa [shrink_base]
    | hm b j r hr =>
      obtain ⟨hb, hs⟩ := make_mem_support.mp hy
      rw [h.shrink_make hb hr hs]
      exact lt_iff.mpr (.inl (WithBot.bot_lt_coe _))
  | hm a k l hl =>
    obtain ⟨ha, hs⟩ := make_mem_support.mp hx
    rw [h.shrink_make ha hl hs]
    induction y using cases_record with
    | hb d => exact False.elim ((lt_iff.mp hxy).elim not_lt_bot fun h ↦ WithBot.coe_ne_bot h.1)
    | hm b j r hr =>
      obtain ⟨hb, hu⟩ := make_mem_support.mp hy
      rw [h.shrink_make hb hr hu]
      have he := Tuple.map_lt_map (f := g) (s := l) (t := r) (fun x hx y hy ↦
        ⟨h.strict.lt_iff_lt (hs x hx) (hu y hy), h.inj.eq_iff (hs x hx) (hu y hy)⟩)
      rw [Tuple.lt_iff, Tuple.lt_iff] at he
      simpa only [lt_iff, make, WithBot.coe_lt_coe, WithBot.coe_inj, h.strict.lt_iff_lt ha hb,
        h.inj.eq_iff ha hb, he] using hxy

end TopologyByExample.Approachability
