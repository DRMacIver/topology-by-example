/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Tail

/-!
# Transport of trace hits through a tail enumeration

Later ordinals remain later under the tail enumeration. Passing to fixed points of
that enumeration leaves a club on which both versions of a hit refer to the same parent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {A : Ω → Set Ω} {U V : Set Ω} {r b : Ω} {e : Ω → Ω → ℕ}

theorem Hits.mono (h : Hits A b U) (hs : U ⊆ V) : Hits A b V := by
  intro θ ht F hf
  obtain ⟨a, ha, hu⟩ := h θ ht F hf
  exact ⟨a, hs ha, hu⟩

theorem Hits.on_tail (h : Hits A b U) (hb : ⊥ < b) (r : Ω) :
    Hits (push r A) (up r b) (up r '' U) := by
  intro θ ht F hf
  have hg : ∀ t ∈ F.image (down r), b < t := by
    intro t hm
    obtain ⟨t, hy, rfl⟩ := Finset.mem_image.mp hm
    have hlt := hf t hy
    exact (up_mono r).lt_iff_lt.mp (hlt.trans_eq
      (up_down_eq ((le_up _ _).trans hlt.le)).symm)
  obtain ⟨a, ha, hθ, hm, hn⟩ := h _ (down_lt hb ht) _ hg
  refine ⟨up r a, mem_image_of_mem _ ha, ?_, ?_, ?_⟩
  · have hy := up_mono r hθ
    rw [up_down] at hy
    exact (le_max_right _ _).trans_lt hy
  · rw [push_up]
    exact mem_image_of_mem _ hm
  intro t ht hh
  exact hn _ (Finset.mem_image_of_mem _ ht) ((up_mono r).injective.mem_set_image.mp hh.2)

theorem Hits.pull (h : Hits A (up r b) (up r '' U)) :
    Hits (fun d ↦ up r ⁻¹' A (up r d)) b U := by
  intro θ ht F hf
  have hg : ∀ t ∈ F.image (up r), up r b < t := by
    intro t hm
    obtain ⟨t, hy, rfl⟩ := Finset.mem_image.mp hm
    exact up_mono r (hf t hy)
  obtain ⟨_, ⟨a, ha, rfl⟩, hθ, hm, hn⟩ := h _ (up_mono r ht) _ hg
  exact ⟨a, ha, (up_mono r).lt_iff_lt.mp hθ, hm, fun t ht ↦
    hn _ (Finset.mem_image_of_mem _ ht)⟩

theorem StrongHits.on_tail (h : StrongHits A (restrict e r) ⊥ b (up r ⁻¹' U))
    (hb : ⊥ < b) : StrongHits (push r A) e r (up r b) U := by
  intro F hf n
  have hg : ∀ y ∈ F.image (down r), ⊥ ≤ y ∧ y < b := by
    intro y hy
    obtain ⟨y, hm, rfl⟩ := Finset.mem_image.mp hy
    exact ⟨bot_le, down_lt hb (hf y hm).2⟩
  apply ((h _ hg n).on_tail hb r).mono
  rintro _ ⟨a, ⟨ha, hu⟩, rfl⟩
  refine ⟨ha, fun y hy hya ↦ ?_⟩
  have he := up_down_eq (hf y hy).1
  have hl := (up_mono r).lt_iff_lt.mp (he.trans_lt hya)
  exact he ▸ (show n < e (up r a) (up r (down r y)) from hu _
    (Finset.mem_image_of_mem _ hy) hl)

theorem tail_club (h : OnClub (fun b ↦ StrongHits A (restrict e r) ⊥ b (up r ⁻¹' U))) :
    OnClub (fun b ↦ StrongHits (push r A) e r b U) := by
  obtain ⟨C, hc, hs⟩ := h
  refine ⟨_, hc.inter cof_ne (up_fixed_club r), fun b hb ↦ ?_⟩
  obtain ⟨hl, hh⟩ := hs b hb.1
  have he : up r b = b := hb.2
  exact ⟨hl, he ▸ hh.on_tail hl.bot_lt⟩

end TopologyByExample.DowkerBounded
