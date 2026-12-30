/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.ExchangeLimits

/-!
# Moving long initial segments close to the root

On the branch whose digits are the natural numbers in order,
each neighbourhood of the root contains arbitrarily long
initial pieces of the arms, even when it misses every tip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem segment_mem {U : Set Space} {w : Word} {t s : I}
    (hm : ∀ r, shrink r (arm w t) ∈ U) (h : s ≤ t) : arm w s ∈ U := by
  let r : I := ⟨s.val / t.val, unitInterval.div_mem s.property.1 t.property.1 h⟩
  have he : r * t = s := by
    apply Subtype.ext
    change s.val / t.val * t.val = s.val
    by_cases ht : t.val = 0
    · have hs := le_antisymm ((show s.val ≤ t.val from h).trans_eq ht) s.property.1
      simp [hs]
    exact div_mul_cancel₀ _ ht
  simpa [he] using hm r

theorem high_levels :
    Tendsto (fun n ↦ level (reading id (cut id n))) atTop (𝓝 1) := by
  apply tendsto_level.comp
  rw [← Nat.cofinite_eq_atTop]
  exact (number_injective.comp (cut_injective id)).tendsto_cofinite

theorem long_segments {t : I} (ht : t < 1) {U : Set Space} (hu : U ∈ 𝓝 root) :
    ∀ᶠ n in atTop, ∀ s ≤ t, arm (cut id n) s ∈ U := by
  filter_upwards [(converge id).eventually (inner_segments hu),
    high_levels.eventually (lt_mem_nhds ht)] with n hn hm s hs
  exact segment_mem hn (hs.trans hm.le)

theorem height_bound {K : Set Space} (hk : IsCompact K) {v : Word} (hv : tip v ∉ K) :
    ∃ t : I, t < 1 ∧ ∀ s, arm v s ∈ K → s ≤ t := by
  let D : Set I := insert 0 (arm v ⁻¹' K)
  have hd : IsCompact D := (hk.isClosed.preimage (continuous_arm v)).isCompact.insert 0
  obtain ⟨t, ht, hm⟩ := hd.exists_isMaxOn (insert_nonempty _ _) continuousOn_id
  refine ⟨t, lt_of_le_of_ne unitInterval.le_one' ?_, fun s hs ↦ hm (mem_insert_of_mem 0 hs)⟩
  rintro rfl
  exact hv ((mem_insert_iff.mp ht).resolve_left one_ne_zero)

end TopologyByExample.BranchHedgehog
