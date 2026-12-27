/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Bounds

/-!
# Representing the constructible hierarchy on ordinal records

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Forcing Record Order

theorem list_preimage {X : Type} {Y : Type*} {s : Set X} {f : X → Y} {v : List Y}
    (h : ∀ y ∈ v, ∃ x ∈ s, f x = y) :
    ∃ w, Inside s w ∧ w.map f = v := by
  induction v with
  | nil => exact ⟨[], inside_nil _, rfl⟩
  | cons y v ih =>
    obtain ⟨x, hx, rfl⟩ := h y List.mem_cons_self
    obtain ⟨w, hw, rfl⟩ := ih (fun _ hz ↦ h _ (List.mem_cons_of_mem _ hz))
    exact ⟨x :: w, inside_cons.mpr ⟨hx, hw⟩, rfl⟩

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L}

theorem Complete.realise (hf : Complete f) (a : L) (φ : ZFFormula) {p : List (Record L)}
    (hp : Inside (Iio (mark a)) p) (hs : ∀ x ∈ p, Staged x) :
    ∃ t : Record L, t.level = a ∧ (f t).value =
      subsetBy (lStage (number a)) φ (p.map fun x ↦ (f x).value) := by
  obtain ⟨q, hq⟩ := (prior_describes f a).pick p
  obtain ⟨k, hk, he⟩ := has_tag q φ p.length
  let l := p.flatMap coords
  have hl := flat_inside hp
  have hc : Chosen (prior f a) k l p := by
    refine ⟨⟨by rw [he], hs, hp, ?_⟩, fun w hw ↦ ?_⟩
    · rw [he, show l.map mark = _ from flat_coords p]
      exact (hq p rfl).mpr rfl
    obtain ⟨hn, _, _, h⟩ := hw
    rw [he] at hn h
    rw [show l.map mark = _ from flat_coords p] at h
    exact (hq w hn).mp h
  refine ⟨make a k l hl, rfl, ?_⟩
  rw [hf.row]
  change meaning f a k l = _
  rw [meaning_of_chosen hk hc, he]

theorem Complete.represents (hf : Complete f) (a : L) :
    ∀ y ∈ lStage (succ (number a)), ∃ t : Record L, t.level = a ∧ (f t).value = y := by
  induction a using (wellFounded_lt (α := L)).induction with
  | h a ih =>
    intro y hy
    rw [lStage_succ] at hy
    obtain ⟨φ, p, hp, rfl⟩ := defPowerset_range hy
    have h (z) (hz : z ∈ p) : ∃ t ∈ {x : Record L | x < mark a ∧ Staged x},
        (f t).value = z := by
      obtain ⟨b, hb, he⟩ := prior_successor (hp z hz)
      obtain ⟨t, ht, ht'⟩ := ih b hb z he
      exact ⟨t, ⟨lt_mark_iff.mpr (ht.trans_lt (WithBot.coe_lt_coe.mpr hb)),
        by simp [Staged, ht]⟩, ht'⟩
    obtain ⟨w, hw, rfl⟩ := list_preimage (f := fun x ↦ (f x).value) h
    exact hf.realise a φ (fun x hx ↦ (hw x hx).1) (fun x hx ↦ (hw x hx).2)

theorem Complete.covers (hf : Complete f) {a : L} {y : ZFSet.{0}} (hy : y ∈ lStage (number a)) :
    ∃ t < mark a, Staged t ∧ (f t).value = y := by
  obtain ⟨b, hb, he⟩ := prior_successor hy
  obtain ⟨t, ht, ht'⟩ := hf.represents b y he
  exact ⟨t, lt_mark_iff.mpr (ht.trans_lt (WithBot.coe_lt_coe.mpr hb)),
    by simp [Staged, ht], ht'⟩

end TopologyByExample.Approachability
