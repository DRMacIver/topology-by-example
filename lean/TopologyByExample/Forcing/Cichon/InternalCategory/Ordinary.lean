/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Read
public import TopologyByExample.Forcing.Cichon.Category.Ordinary

/-!
# The ordinary meaning of real codes

The real-coded sections are cofinal in the meagre ideal of Baire space
in its standard topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

open BooleanCategory

theorem meagreRegion_isMeagre (c : ℕ → ℕ) :
    IsMeagre {x | MeagreRegion c x} :=
  (dense_checked c).isMeagre.mono fun x hx => (checked_misses c x).mpr hx

theorem isMeagre_iff_region {s : Set (ℕ → ℕ)} :
    IsMeagre s ↔ ∃ c, ∀ x ∈ s, MeagreRegion c x := by
  constructor
  · intro h
    obtain ⟨C, hd, he⟩ := isMeagre_iff.mp h
    refine ⟨writeCode C, fun x hx => ?_⟩
    rw [MeagreRegion, wordCode_writeCode]
    exact ⟨hd, he x hx⟩
  · rintro ⟨c, hc⟩
    exact (meagreRegion_isMeagre c).mono fun x hx => hc x hx

end TopologyByExample.Forcing.Reflection
