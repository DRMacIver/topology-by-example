/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Continuous minima along compact fibres

The bounds used for small perturbations must vary continuously with the
base point, and must hold simultaneously along an interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Banach.Shrinking

/-- Take the minimum in the second variable and retain continuity in the first. -/
theorem exists_continuous_min {Z A : Type*} [TopologicalSpace Z] [TopologicalSpace A]
    [CompactSpace A] [Nonempty A] {r : Z × A → ℝ} (hr : Continuous r) :
    ∃ m : Z → ℝ, Continuous m ∧
      ∀ z, (∃ a, m z = r (z, a)) ∧ ∀ a, m z ≤ r (z, a) := by
  let f (z : Z) (a : A) := r (z, a)
  refine ⟨_, isCompact_univ.continuous_sInf (f := f) hr, fun z ↦ ?_⟩
  have hf : Continuous (f z) := hr.comp (continuous_const.prodMk continuous_id)
  obtain ⟨a, -, he, hm⟩ := isCompact_univ.exists_sInf_image_eq_and_le
    univ_nonempty hf.continuousOn
  exact ⟨⟨a, he⟩, fun b ↦ he.trans_le (hm b (mem_univ _))⟩

end TopologyByExample.Banach.Shrinking
