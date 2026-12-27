/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CollapseOrder
public import TopologyByExample.Theorems.Approachability.AtomicQueries

/-!
# Reading two corresponding levels simultaneously

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr

/-- The two interpretations of an individual. -/
def pair {T : Type} (g : T → T) (x : T) : Bool → T
  | false => x
  | true => g x

variable {L : Type} [LinearOrder L] {s : Set L} {g : L → L} {d a : L}

@[simp] theorem values_left {T : Type} (f : T → T) (v : List T) :
    values (v.map (pair f)) false = v := by simp [values, Function.comp_def, pair]

@[simp] theorem values_right {T : Type} (f : T → T) (v : List T) :
    values (v.map (pair f)) true = v.map f := by simp [values, Function.comp_def, pair]

theorem Described.mono {A : Type} {a : A → L} {v w : List (A → Record L)}
    {x} (hx : Described a v x) (h : v ⊆ w) : Described a w x := by
  cases hx with
  | earlier hm hl => exact .earlier (h hm) hl
  | top hp hd => exact .top (fun _ hx ↦ h (hp hx)) hd

theorem Compression.describe_pair (h : Compression g s (Iio d)) (ha : a ∈ s)
    {x : Record L} (hx : x ∈ support s) (hl : x.level ≤ a) :
    ∃ v, Inside (support s ∩ Iio (mark a)) v ∧
      Described (pair g a) (v.map (pair (shrink g))) (pair (shrink g) x) := by
  rcases hl.eq_or_lt with he | ht
  · induction x using cases_record with
    | hb => exact (WithBot.coe_ne_bot he.symm).elim
    | hm b k l hb =>
      obtain rfl : b = a := WithBot.coe_inj.mp he
      have hs := (make_mem_support.mp hx).2
      refine ⟨l.map mark, ?_, .top (k := k) (List.Subset.refl _) ⟨?_, ?_, ?_⟩⟩
      · intro t ht
        obtain ⟨j, hj, rfl⟩ := List.mem_map.mp ht
        exact ⟨mark_mem_support.mpr (hs _ hj), mark_lt_mark.mpr (hb _ hj)⟩
      · rintro (_ | _)
        · rfl
        · simp only [pair, h.shrink_make ha hb hs]; rfl
      · rintro (_ | _)
        · rfl
        · simp only [pair, h.shrink_make ha hb hs]; rfl
      · rintro (_ | _)
        · rw [values_left]; rfl
        · rw [values_right, pair, h.shrink_make ha hb hs]
          simp [make, Function.comp_def]
  · have hm : x ∈ support s ∩ Iio (mark a) := ⟨hx, lt_mark_iff.mpr ht⟩
    exact ⟨[x], by simp [hm.1, hm.2], .earlier List.mem_cons_self
      (fun | false => hm.2 | true => (h.records_below ha).maps hm)⟩

end TopologyByExample.Approachability
