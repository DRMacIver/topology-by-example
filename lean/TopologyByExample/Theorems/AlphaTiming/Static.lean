/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Order
public import TopologyByExample.Theorems.AlphaChoice.Static
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Reindexing the static choice problem

On arrays of converging rows we may repeat a row arbitrarily often.
A hit after repetition is a hit on the corresponding original row.
Thus ordinary Katětov reducibility controls implications, even when the
witnessing map has infinite fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal Function

namespace TopologyByExample.Alpha.Timing

open Choice

variable {I J : Set (Set ℕ)} {X : Type*} [TopologicalSpace X] {x : X}
  {s : ℕ → Set X} {P : Set ℕ → Prop}

/-- For the necessity of the hit-ideal test we can drop disjointness. -/
theorem hits (h : Static x P) (hs : Rows x s) : ∃ H ∈ rowIdeal .hit x s, P H := by
  obtain ⟨H, hp, u, hu, hm⟩ := h fun n ↦
    ⟨s n, offer_of_converges (hs n).2.2 (hs n).2.1⟩
  exact ⟨H, ⟨range u, converges_range_of_tendsto hu,
    fun n hn ↦ ⟨u n, hm n hn, mem_range_self n⟩⟩, hp⟩

/-- The same reindexing test works for any of the three row ideals
when repetitions of rows are allowed. -/
theorem row_iff (hi : Law I) (q : Portion) :
    (∀ s, Rows x s → ∃ H ∈ rowIdeal q x s, H ∉ I) ↔
      ∀ s, Rows x s → ¬ Below (rowIdeal q x s) I := by
  constructor
  · rintro h s hs ⟨f, hf⟩
    obtain ⟨H, ⟨A, ha, hm⟩, hn⟩ := h _ (hs.reindex f)
    apply hn
    apply hi.lower (subset_preimage_image f H)
    refine hf _ ⟨A, ha, ?_⟩
    rintro _ ⟨i, hi, rfl⟩
    exact hm i hi
  intro h s hs
  by_contra! hf
  exact h s hs ⟨id, hf⟩

/-- Static selection is equivalent to excluding an entire Katětov
lower set of hit ideals. -/
theorem static_iff (hi : Law I) :
    Static x (· ∉ I) ↔ ∀ s, Rows x s → ¬ Below (rowIdeal .hit x s) I := by
  rw [← row_iff hi]
  exact ⟨fun h _ hs ↦ hits h hs, fun h ↦ (Choice.static_iff hi.proper).mpr
    fun s hs _ ↦ h s hs⟩

/-- A Katětov reduction gives an implication for arbitrary spaces. -/
theorem static_of_below (hi : Law I) (hj : Law J) (h : Below I J) :
    Static x (· ∉ J) → Static x (· ∉ I) :=
  fun hJ ↦ (static_iff hi).mpr fun s hs hb ↦ (static_iff hj).mp hJ s hs (hb.trans h)

/-- Every ideal timing rule implies the ordinary α₄ condition. -/
theorem four_of_static (hi : Law I) (h : Static x (· ∉ I)) : Selects .four x :=
  static_infinite.mp (static_of_below law_fin hi (fin_below hi) h)

/-- The α₂ condition suffices for every ideal timing rule. -/
theorem static_of_two (hi : Law I) (h : Selects .two x) : Static x (· ∉ I) := by
  intro a
  obtain ⟨u, hu, hm⟩ := every_iff.mpr h a
  exact ⟨univ, hi.proper, u, hu, fun n _ ↦ hm n⟩

end TopologyByExample.Alpha.Timing
