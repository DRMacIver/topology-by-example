/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Witnesses
public import TopologyByExample.Theorems.Approachability.Condensation

/-!
# Recovering a substructure from the ordinal markers it contains

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record

variable {L : Type} [LinearOrder L] {f : Table L} {H : Set (Record L)} {d : L}

theorem Witnesses.eq_support (hw : Witnesses (prior f d) H)
    (hs : H ⊆ Iio (mark d)) (hb : ∀ c, base c ∈ H) :
    H = support (mark ⁻¹' H) := by
  apply le_antisymm
  · intro x hx
    have hi : Inside H [x, base x.name] := by simp [hb, hx]
    have hp : Inside H x.points := by
      apply hw.unique (j := 0) hi (points_below (hs hx)) (inside_nil _)
      · change syntaxRel _
        simp
      · intro z hz
        change syntaxRel _ at hz
        simpa [eq_comm] using hz
    exact fun a ha ↦ hp _ (List.mem_map_of_mem ha)
  · intro x hx
    have hlt : x < mark d :=
      support_below (s := mark ⁻¹' H) (fun _ h ↦ mark_lt_mark.mp (hs h)) hx
    have hi : Inside H (base x.name :: x.points) :=
      inside_cons.mpr ⟨hb _, Inside.map (f := mark) (s := mark ⁻¹' H) hx (fun _ h ↦ h)⟩
    obtain ⟨y, hy, he⟩ := hw.one (j := 0) (inside_nil _) hlt hi
      (show syntaxRel (x :: base x.name :: x.points) from syntax_iff.mpr ⟨rfl, rfl⟩)
    obtain ⟨hn, hp⟩ := syntax_iff.mp he
    rwa [← points_ext hn hp]

variable [WellFoundedLT L] {s : Set L}

theorem Witnesses.earlier (hf : Complete f) (hw : Witnesses (prior f d) (support s))
    (hs : s ⊆ Iio d) : EarlierElementary f s := by
  intro a ha
  refine elementary_of_exists (M := prior f a) (H := support s ∩ Iio (mark a))
    inter_subset_right ?_
  intro q v hv x hx he
  obtain ⟨k, _, hk⟩ := has_tag q (.eq 0 0) 0
  let t := make a k [] (inside_nil _)
  have ht : t ∈ support s := make_mem_support.mpr ⟨ha, inside_nil _⟩
  have ht' (y) : atomic f 1 (t :: y :: v) ↔
      Inside (Iio (mark a)) (y :: v) ∧ q.eval (prior f a) (y :: v) := by
    change (f t).answer _ ↔ _
    rw [show f t = _ from hf.row _ _ _ _]
    change test (prior f a) k [] _ ↔ _
    simp [test, hk, prior, view]
  have hx' : x < mark d := lt_trans hx (mark_lt_mark.mpr (hs ha))
  obtain ⟨y, hy, he'⟩ := hw.one (j := 1) (u := [t]) (by simp [ht]) hx'
    (hv.mono inter_subset_left) ((ht' x).mpr
      ⟨inside_cons.mpr ⟨hx, hv.mono inter_subset_right⟩, he⟩)
  exact ⟨y, ⟨hy, (inside_cons.mp ((ht' y).mp he').1).1⟩, ((ht' y).mp he').2⟩

end TopologyByExample.Approachability
