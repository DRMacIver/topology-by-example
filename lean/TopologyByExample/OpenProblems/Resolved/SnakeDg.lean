/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Spaces.SnakeDg.Snake
import TopologyByExample.Spaces.SnakeDg.Cuts

/-!
# Chainability does not imply Dimensionsgrad one (TBE-OP-2913)

Charalambous and Krzempek answered the question negatively by a
resolution of the pseudo-arc. Here the underlying space of the
resolution is the Knaster bucket handle. Every cut between two
closed levels contains an arc, so no such cut has Dimensionsgrad zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Opit2Ch57To70

/-- The resolution of the bucket handle does not have Dimensionsgrad at most one. -/
theorem snake_not_brouwerDgLe_one : ¬ BrouwerDgLe 1 SnakeDg.Space := by
  rintro ⟨R, hR, empty, step⟩
  obtain ⟨H, hc, -, -, h, hr⟩ := step 1 univ hR _ _ (SnakeDg.closed_slice SnakeDg.low)
    (SnakeDg.closed_slice SnakeDg.high)
    (SnakeDg.disjoint_slices.mono inter_subset_right inter_subset_right)
  have hh : SnakeDg.Hits H := fun K ↦ h K (subset_univ _)
  obtain ⟨K, hk, hp, ht, x, hx, y, hy, hn⟩ := SnakeDg.continuum_in_cut hh hc
  rw [univ_inter] at hr
  obtain ⟨L, -, -, -, hL, he⟩ := step 0 H hr {x} {y} isClosed_singleton isClosed_singleton
    ((disjoint_singleton.mpr hn).mono inter_subset_right inter_subset_right)
  obtain ⟨z, hz, hz'⟩ := hL K hk hp ht ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  have hm : z ∈ H ∩ L := ⟨hk hz, hz'⟩
  rw [empty _ he] at hm
  exact hm.elim

/-- The answer to Chatyrko's Question 6 is negative in ZFC. -/
theorem not_chatyrkoSnakeLikeCompactBrouwerDgOne :
    ¬ ChatyrkoSnakeLikeCompactBrouwerDgOne := by
  intro h
  have hc : IsContinuum SnakeDg.Space :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  exact snake_not_brouwerDgLe_one (h SnakeDg.Space hc SnakeDg.chainable).1

end TopologyByExample.OpenProblems.Opit2Ch57To70
