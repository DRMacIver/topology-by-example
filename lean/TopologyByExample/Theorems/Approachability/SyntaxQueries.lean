/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.RecordVectors

/-!
# Moving finite syntax tests down one level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v w : List (A → Record L)} {x : A → Record L}

theorem Described.name (h : Described a v x) (c : Label) :
    Reads (Before f a) v (fun i ↦ x i = base c) := by
  cases h with
  | earlier hm => exact read_name hm c
  | top _ hd =>
    apply (read_const False).congr
    exact fun i ↦ iff_of_false id fun he ↦ hd.not_lt i (he ▸ base_lt_mark c _)

theorem Described.staged (h : Described a v x) :
    Reads (Before f a) v (fun i ↦ Staged (x i)) := by
  cases h with
  | earlier hm => exact read_staged hm
  | top _ hd => exact (read_const True).congr fun i ↦ iff_of_true trivial (hd.staged i)

theorem AtLevel.lower {p : List (A → Record L)} {k} (hd : AtLevel a k p x) (hp : p ⊆ v) :
    DescribesList a v p := by
  apply DescribesList.of_sub hp
  intro i t ht
  rw [hd.args] at ht
  obtain ⟨j, hj, rfl⟩ := List.mem_map.mp ht
  exact mark_lt_mark.mpr (hd.shape i j hj)

theorem Described.syntax_query (hx : Described a v x) (h : DescribesList a v w) :
    Reads (Before f a) v (fun i ↦ syntaxRel (x i :: values w i)) := by
  cases hx with
  | earlier hm ht =>
    rcases h.dichotomy with ⟨hw, _⟩ | hw
    · exact (read_rel (M := Before f a) (u := x :: w) 0
        (List.cons_subset.mpr ⟨hm, hw⟩)).congr fun _ ↦ Iff.rfl
    · apply (read_const False).congr
      intro i
      apply iff_of_false id
      rintro ⟨y, hy⟩
      obtain ⟨rfl, he⟩ := List.cons.inj hy
      exact hw i (he.symm ▸ inside_cons.mpr ⟨base_lt_mark _ _, points_below (ht i)⟩)
  | @top k p hp hd =>
    cases w with
    | nil =>
      apply (read_const False).congr
      simp [syntaxRel]
    | cons y w =>
      obtain ⟨hy, hw⟩ := described_cons.mp h
      have h1 : Described a v (mark ∘ a) := .top (by simp) (atLevel_mark a)
      have h2 := described_cons.mpr ⟨h1, hd.lower hp⟩
      apply ((hy.name (naming.symm k)).and (hw.eq h2)).congr
      intro i
      simp [syntaxRel, hd.points i, Record.name, hd.tag i]

end TopologyByExample.Approachability
