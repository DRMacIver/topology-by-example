/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPerfect
public import TopologyByExample.Spaces.ThinDeletionTightness

/-!
# The exact threshold for uncountable Polish originals

Below the continuum the tightness is the successor of the
deletion bound. At the continuum the topology becomes the
α-topology and the tightness returns to countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X]
  {κ : Cardinal.{0}}

theorem tightness_below (hk : κ < 𝔠) :
    tightness (Space X κ) = Order.succ (max ℵ₀ κ) := by
  obtain ⟨N, hn, he, -⟩ := large_set X
  exact upper.antisymm (lower hn (lt_of_lt_of_eq (max_lt aleph0_lt_continuum hk) he.symm))

theorem no_tight (hk : κ < 𝔠) : ¬CountablyTightSpace (Space X κ) := by
  obtain ⟨N, hn, he, -⟩ := large_set X
  exact fun h ↦ (max_lt aleph0_lt_continuum hk).not_ge (he.ge.trans (tight_iff.mp h N hn))

theorem tightness_bound :
    CountablyTightSpace (Space X κ) ↔ 𝔠 ≤ κ :=
  ⟨fun h ↦ le_of_not_gt fun hn ↦ no_tight hn h, fun hk ↦ tight_of_full
    ((polish_size X).trans_le hk)⟩

theorem tightness_countable :
    tightness (Space X ℵ₀) = ℵ₁ := by
  rw [tightness_below aleph0_lt_continuum, max_self, succ_aleph0]

end TopologyByExample.ThinDeletion
