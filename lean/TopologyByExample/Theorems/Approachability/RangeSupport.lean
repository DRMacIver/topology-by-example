/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ElementaryRange

/-!
# Filling the initial interval covered by a numbering in a substructure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

variable {S : Set L} {t : Record L} {π : L → L}

omit [WellFoundedLT L] in
theorem keys_support (h : Iio m ⊆ S) : keys m ⊆ support S := by
  rintro _ ⟨i, hi, rfl⟩
  exact mark_mem_support.mpr (h hi)

theorem EarlierElementary.initial (he : EarlierElementary f S) (hf : Complete f)
    (hm : Iic m ⊆ S) (ha : a ∈ S) (hl : m < a)
    (ht : t ∈ support S) (hu : (a : WithBot L) < t.level)
    (ho : ∀ i ∈ S, i < a → ∃ x ∈ keys m, (f t).answer [x, mark i])
    (hj : ∀ x ∈ keys m, ∃ i ∈ S, i < a ∧
      ∀ y ∈ support S, (f t).answer [x, y] → y = mark i) :
    Iio a ⊆ S := by
  induction t using cases_record with
  | hb => exact (not_lt_bot hu).elim
  | hm b k l h =>
    obtain ⟨hb, hs⟩ := make_mem_support.mp ht
    have hab := WithBot.coe_lt_coe.mp hu
    let H := support S ∩ Iio (mark b)
    have hk : keys m ⊆ H := subset_inter (keys_support (Iio_subset_Iic_self.trans hm))
      (keys_below.trans (Iic_subset_Iio.mpr (mark_lt_mark.mpr (hl.trans hab))))
    have hp : Inside H (l.map mark) := by
      intro x hx
      obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
      exact ⟨mark_mem_support.mpr (hs _ hi), mark_lt_mark.mpr (h _ hi)⟩
    let q := (instruction k).1
    have hq (x) (hx : x ∈ keys m) (y) (hy : y ∈ H) :
        (f (make b k l h)).answer [x, y] ↔ q.eval (prior f b) (x :: y :: l.map mark) := by
      rw [hf.row]
      change test (prior f b) k l [x, y] ↔ _
      exact and_iff_right (inside_cons.mpr ⟨(hk hx).2,
        inside_cons.mpr ⟨hy.2, inside_nil _⟩⟩)
    have he' : Elementary (prior f b) H := he b hb
    have ma : mark a ∈ H := ⟨mark_mem_support.mpr ha, mark_lt_mark.mpr hab⟩
    have mm : mark m ∈ H := ⟨mark_mem_support.mpr (hm le_rfl),
      mark_lt_mark.mpr (hl.trans hab)⟩
    have hs' : keys a ⊆ H := by
      apply elementary_onto (q := q) he' inter_subset_right ma mm hk hp
      · rintro _ ⟨i, hi, rfl⟩ hy
        obtain ⟨x, hx, hxy⟩ := ho i (mark_mem_support.mp hy.1) hi
        exact ⟨x, hx, (hq x hx _ hy).mp hxy⟩
      · intro x hx
        obtain ⟨i, hi, hia, hh⟩ := hj x hx
        exact ⟨mark i, ⟨mark_mem_support.mpr hi, mark_lt_mark.mpr (hia.trans hab)⟩,
          fun y hy ho ↦ hh y hy.1 ((hq x hx y hy).mpr ho)⟩
    exact fun i hi ↦ mark_mem_support.mp (hs' (mem_image_of_mem _ hi)).1

end TopologyByExample.Approachability
