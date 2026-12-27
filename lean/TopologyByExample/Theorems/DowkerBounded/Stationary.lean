/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Transport

/-!
# Simultaneous unbounded hits are stationary

Thin an unbounded set to the least point above each member of a club. Between any
two different selected points there is a club point, allowing equality with the lower one.
Every positive accumulation ordinal of the selected points belongs to the club.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {C U : Set Ω}

/-- Thin to a cofinal subset whose accumulation ordinals belong to a given club. -/
theorem thin_to_club (hc : IsClub C) (hu : ¬BddAbove U) :
    ∃ V ⊆ U, ¬BddAbove V ∧ ∀ b : Ω, ⊥ < b →
      (∀ θ < b, ∃ a ∈ V, θ < a ∧ a < b) → b ∈ C := by
  have he (c : Ω) : (U ∩ Ioi c).Nonempty := not_bddAbove_iff.mp hu c
  choose f hf hm using fun c ↦ wellFounded_lt.has_min _ (he c)
  refine ⟨f '' C, image_subset_iff.mpr fun c _ ↦ (hf c).1, ?_, ?_⟩
  · rw [not_bddAbove_iff]
    intro a
    obtain ⟨c, hc', ha⟩ := hc.isCofinal a
    exact ⟨f c, mem_image_of_mem _ hc', ha.trans_lt (hf c).2⟩
  intro b hb ht
  have h (θ : Ω) (hθ : θ < b) : ∃ c ∈ C, θ < c ∧ c < b := by
    obtain ⟨_, ⟨x, _, rfl⟩, hx, hxb⟩ := ht θ hθ
    obtain ⟨_, ⟨y, hy, rfl⟩, hxy, hyb⟩ := ht _ hxb
    have hle : f x ≤ y := le_of_not_gt fun hh ↦ hm y _ ⟨(hf x).1, hh⟩ hxy
    exact ⟨y, hy, hx.trans_le hle, lt_trans (hf y).2 hyb⟩
  obtain ⟨x, hx, _, hxb⟩ := h ⊥ hb
  refine hc.isLUB_mem (inter_subset_left (t := Iio b)) ⟨x, hx, hxb⟩
    ⟨fun _ h ↦ (mem_Iio.mp h.2).le, ?_⟩
  intro y hy
  by_contra! hlt
  obtain ⟨z, hz, hyz, hzb⟩ := h _ hlt
  exact hyz.not_ge (hy ⟨hz, hzb⟩)

/-- The unbounded simultaneous-hit requirement for arbitrary finite deletions. -/
def Simultaneous (A : Ω → Set Ω) : Prop :=
  ∀ U V : Set Ω, ¬BddAbove U → ¬BddAbove V → ∀ b, ∃ d,
    b < d ∧ Hits A d U ∧ Hits A d V

/-- For a single system, stationary simultaneous hits are equivalent to unbounded ones. -/
theorem simultaneous_iff {A : Ω → Set Ω} (ha : ∀ b, A b ⊆ Iio b) :
    Simultaneous A ↔ ∀ U V : Set Ω, ¬BddAbove U → ¬BddAbove V →
      IsStationary {d | IsSuccLimit d ∧ Hits A d U ∧ Hits A d V} := by
  constructor
  · intro h U V hu hv C hc
    obtain ⟨W, hw, hW, hp⟩ := thin_to_club (hc.inter cof_ne limit_club) hu
    obtain ⟨d, hd, hh, hg⟩ := h W V hW hv ⊥
    have hm := hp d hd (fun θ hθ ↦ by
      obtain ⟨a, haW, ht, had, _⟩ := hh θ hθ ∅ (by simp)
      exact ⟨a, haW, ht, ha d had⟩)
    exact ⟨d, ⟨hm.2, hh.mono hw, hg⟩, hm.1⟩
  intro h U V hu hv b
  obtain ⟨d, hd, hb⟩ := h U V hu hv (isClub_Ioi b)
  exact ⟨d, hb, hd.2⟩

end TopologyByExample.DowkerBounded
