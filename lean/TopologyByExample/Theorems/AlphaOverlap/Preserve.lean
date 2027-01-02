/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Drop

/-!
# Preserving a single game

Suppose the adversary could force membership in every infinite
subunion of an array. After the first move, a finite exceptional
cover splits the cells into two parts. Off the cover the game budget
has decreased. On the cover the incidence rank drops by a block.
Run the two resulting strategies in parallel. The natural sum of
the two parameters bounds this recursion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

/-- If every infinite subunion admits a winning strategy at budget α,
emptiness can already be forced. Count the incidence rank in blocks
of length ω. -/
theorem erase {s t : ℕ → Set D} {α β : Ordinal.{0}} {C : Set D} {I : Set ℕ}
    (ht : Ranked (ω * β) t) (ha : α < ω₁) (hi : I.Infinite)
    (h : ∀ J ⊆ I, J.Infinite → Spoil s (· ⊆ portion t J) α C) :
    Spoil s (· ⊆ ∅) (Order.succ (naturalSum α β)) C := by
  rcases C.eq_empty_or_nonempty with hc | hc
  · exact .done (subset_empty_iff.mpr hc)
  obtain ⟨γ, hg, m, hh⟩ := first_move ht.compactIncidence.pointFinite ha hi hc h
  rw [Spoil]
  refine .inr ⟨⟨_, mem_Iio.mpr (Order.lt_succ _)⟩, m, fun N ↦ ?_⟩
  obtain ⟨F, hf, hn, E, he, M, hm, hw⟩ := hh N
  refine ⟨F, hf, hn, spoil_parts (B := portion t E) ?_ ?_⟩
  · exact (erase ht (hg.trans ha) hm hw).mono (Order.succ_le_iff.mpr (naturalSum_left hg β))
  let B := cut s C F ∩ portion t E
  rcases B.eq_empty_or_nonempty with hb | hb
  · exact .done (subset_empty_iff.mpr hb)
  have hB : B ⊆ C := fun _ hz ↦ hz.1.1
  obtain ⟨b, hl, u, hu, L, hL, hk⟩ :=
    drop_block ht hi he inter_subset_right hb fun J hj hJ ↦
      (h J hj hJ).subset (fun _ _ h₁ h₂ ↦ h₁.trans h₂) hB
  exact (erase hu ha hL hk).mono (Order.succ_le_iff.mpr (naturalSum_right α hl))
termination_by naturalSum α β
decreasing_by
  · exact naturalSum_left hg β
  exact naturalSum_right α hl

/-- Some infinite subunion of a short array can be deleted without
destroying a prescribed defence. -/
theorem Rich.preserve {δ : Scale} {s t : ℕ → Set D} {C : Set D} {I : Set ℕ}
    (h : Rich δ s C) (ht : Short δ t) (hi : I.Infinite) (k : ℕ) (d : Iio δ.bound) :
    ∃ J ⊆ I, J.Infinite ∧ ¬ Spoil s (· ⊆ portion t J) d.val {z ∈ C | k ≤ z.1} := by
  by_contra! hn
  obtain ⟨β, hb, ht⟩ := ht
  have hd : d.val < δ.bound := d.property
  have hl := Scale.succ_lt (naturalSum_lt δ.principal hd hb)
  exact h k ⟨_, hl⟩ (erase ht (hd.trans δ.countable) hi hn)

end TopologyByExample.Alpha.Overlap
