/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Simultaneous

/-!
# Small bases for countable sums of filters

When the dominating number is ℵ₁, small bases pass to a sum along a countable family
by simultaneously refining all inner filter members.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Cardinal CardinalCharacteristics

/-- A countable sum of filters with bases of size at most ℵ₁ again has such a base. -/
theorem SmallBase.bind {I α : Type} [Countable I] {p : Filter I} (hp : SmallBase p ℵ₁)
    (hd : dominatingNumber ≤ ℵ₁) (Q : I → Filter α) (hq : ∀ i, SmallBase (Q i) ℵ₁) :
    SmallBase (p.bind Q) ℵ₁ := by
  classical
  obtain ⟨B, hm, hu, hr⟩ := hp
  obtain ⟨H, hh, hl, hs⟩ := simultaneous hd Q hq
  let b (z : B × H) := ⋃ i ∈ z.1.val, z.2.val i
  refine ⟨range b, mk_range_le.trans ?_, ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hm hh).trans (mul_eq_self aleph0_lt_aleph_one.le).le
  · rintro _ ⟨z, rfl⟩
    refine mem_bind.mpr ⟨_, hu _ z.1.property, fun i hi ↦ ?_⟩
    exact mem_of_superset (hl _ z.2.property i) fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hi, hx⟩
  intro U ho
  obtain ⟨V, hv, hw⟩ := mem_bind.mp ho
  obtain ⟨S, hS, hsub⟩ := hr V hv
  let A (i : I) := if i ∈ V then U else Set.univ
  have ha (i : I) : A i ∈ Q i := by
    dsimp only [A]
    split
    · exact hw i ‹_›
    exact univ_mem
  obtain ⟨a, ha, hk⟩ := hs A ha
  refine ⟨_, mem_range_self (⟨S, hS⟩, ⟨a, ha⟩), iUnion₂_subset fun i hi ↦ ?_⟩
  simpa only [A, hsub hi, ↓reduceIte] using hk i

end TopologyByExample.TreePiWeights
