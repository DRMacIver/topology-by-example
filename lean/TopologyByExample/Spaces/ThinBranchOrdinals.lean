/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchLists
public import TopologyByExample.Spaces.ThinBranchCalibration
public import TopologyByExample.Spaces.OmegaOne

/-!
# A thin family of branches which cannot be named on countable lists

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open OmegaOne

/-- One enumeration of the predecessors of each nonzero countable ordinal. -/
def ordinals : Set (ℕ → OmegaOne) := enumIio '' Ioi ⊥

theorem enum_inj : Set.InjOn enumIio (Ioi ⊥) := by
  have aux (a b : OmegaOne) (ha : ⊥ < a) (h : a < b) : enumIio a ≠ enumIio b := by
    obtain ⟨i, hi⟩ := exists_enumIio_eq h
    intro he
    have := enumIio_lt ⟨⊥, ha⟩ i
    rw [he, hi] at this
    exact lt_irrefl _ this
  intro a ha b hb he
  exact le_antisymm (le_of_not_gt fun h ↦ aux _ _ hb h he.symm)
    (le_of_not_gt fun h ↦ aux _ _ ha h he)

theorem ordinals_thin : Thin ordinals := by
  intro S hs
  obtain ⟨b, hb⟩ := bddAbove_of_countable hs
  obtain ⟨c, hc⟩ := exists_gt b
  apply ((countable_Iic c).image enumIio).mono
  rintro _ ⟨⟨a, _, rfl⟩, h⟩
  refine ⟨a, mem_Iic.mpr (le_of_not_gt ?_), rfl⟩
  intro ha
  obtain ⟨j, hj⟩ := exists_enumIio_eq ha
  exact hc.not_ge (hb (h ⟨j, hj⟩))

theorem ordinals_size : #ordinals ≤ #OmegaOne :=
  (mk_image_le).trans (mk_set_le _)

theorem ordinals_unlisted : ¬Listed ordinals := by
  rintro ⟨L, hc, ht⟩
  let A (t : Node OmegaOne) := {a : OmegaOne | ⊥ < a ∧ enumIio a ∈ L t}
  let letter (a : OmegaOne) := seg (fun _ ↦ a) 1
  have ha (t : Node OmegaOne) : (A t).Countable :=
    Set.MapsTo.countable_of_injOn (f := enumIio) (fun _ hx ↦ hx.2)
      (enum_inj.mono fun _ hx ↦ hx.1) (hc t)
  obtain ⟨S, hs, hh⟩ := calibrate (fun t ↦ letter '' insert ⊥ (A t))
    (fun t ↦ ((ha t).insert _).image _)
  have hit (t : Node OmegaOne) (h : t ∈ over S) {a : OmegaOne} (hx : a ∈ insert ⊥ (A t)) :
      a ∈ S := hh t h (mem_image_of_mem letter hx) ⟨0, Nat.zero_lt_one⟩
  have hbot : ⊥ ∈ S := hit (seg (fun _ ↦ ⊥) 0) (fun i ↦ Fin.elim0 i) (mem_insert _ _)
  have hn : Sᶜ.Nonempty := nonempty_compl.mpr (fun e ↦ not_countable_univ (e ▸ hs))
  obtain ⟨a, hmiss, hm⟩ := wellFounded_lt.has_min _ hn
  have hpos : ⊥ < a := bot_lt_iff_ne_bot.mpr (fun e ↦ hmiss (e.symm ▸ hbot))
  obtain ⟨n, hn⟩ := ht _ ⟨a, hpos, rfl⟩
  apply hmiss
  apply hit (seg (enumIio a) n) _ (Or.inr ⟨hpos, hn⟩)
  exact fun i ↦ by_contra fun h ↦ hm _ h (enumIio_lt ⟨⊥, hpos⟩ i)

end TopologyByExample.ThinBranch
