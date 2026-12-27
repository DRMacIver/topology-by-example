/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinDistinguish

/-!
# Closed partitions by the matching old motion

Where the old values are distinct, the identity of the matching motion is constant on every
σ-connected trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open RadialMore

theorem one_label {Z : Type} [TopologicalSpace Z] (hc : SigmaConnected Z)
    (G : Subgroup Motion) [Countable G] {u v : Z → V}
    (hu : Continuous u) (hv : Continuous v)
    (hd : ∀ z, Distinct G (u z)) (he : ∀ z, v z ∈ orbit G (u z)) :
    ∃ g : G, ∀ z, g.val (u z) = v z := by
  choose f hf using he
  let e := (Countable.exists_injective_nat G).choose
  have hi : Injective e := (Countable.exists_injective_nat G).choose_spec
  have h (n : ℕ) : IsClosed {z | e (f z) = n} := by
    by_cases hm : ∃ z, e (f z) = n
    · obtain ⟨y, rfl⟩ := hm
      have h' : {z | e (f z) = e (f y)} = {z | (f y).val (u z) = v z} := by
        ext z
        exact ⟨fun hn ↦ (hi hn) ▸ hf z, fun hh ↦
          congrArg e (hd _ _ _ ((hf z).trans hh.symm))⟩
      rw [h']
      exact isClosed_eq ((f y).val.continuous.comp hu) hv
    · rw [show {z | e (f z) = n} = ∅ from eq_empty_of_forall_notMem fun z hz ↦ hm ⟨z, hz⟩]
      exact isClosed_empty
  rcases isEmpty_or_nonempty Z with hem | hn
  · exact ⟨1, isEmptyElim⟩
  obtain ⟨y⟩ := hn
  exact ⟨f y, fun z ↦ (hi (hc.out (fun x ↦ e (f x)) h z y)) ▸ hf z⟩

end TopologyByExample.VerticalBernstein
