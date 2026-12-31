/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.CoverSize
public import TopologyByExample.Theorems.BranchHedgehog.TightnessLower
import Mathlib.Analysis.Real.Cardinality

/-!
# Tightness continuum for compact-open maps on the hedgehog

Every Hausdorff target of size at most continuum containing
a path with distinct endpoints gives the same tightness.
This includes the real line and the hedgehog itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval
open Cardinal Cardinals

theorem size_le : #Space ≤ 𝔠 := by
  have hs : Surjective (uncurry arm) := by
    intro x
    obtain ⟨w, t, he⟩ := exists_arm x
    exact ⟨(w, t), he⟩
  apply (mk_le_of_surjective hs).trans
  rw [mk_prod, lift_id, lift_id, mk_unitInterval]
  exact mul_le_of_le aleph0_le_continuum
    ((show #Word ≤ ℵ₀ from mk_le_aleph0).trans aleph0_le_continuum) le_rfl

theorem map_bound {Y : Type} [TopologicalSpace Y] [T2Space Y] (hy : #Y ≤ 𝔠) :
    #C(Space, Y) ≤ 𝔠 := by
  have : CountableNetwork Space := network
  have : SeparableSpace Space := density_eq_aleph0_iff.mp
    (le_antisymm ((density_le_networkWeight Space).trans CountableNetwork.weight)
      (aleph0_le_density _))
  let r (f : C(Space, Y)) := f ∘ denseSeq Space
  have hi : Injective r := by
    intro f g he
    exact ContinuousMap.coe_injective
      ((denseRange_denseSeq Space).equalizer f.continuous g.continuous he)
  apply (mk_le_of_injective hi).trans
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right hy).trans_eq continuum_power_aleph0

theorem map_tightness {Y : Type} [TopologicalSpace Y] [T2Space Y] (hy : #Y ≤ 𝔠)
    {γ : I → Y} (hγ : Continuous γ) (hn : γ 0 ≠ γ 1) :
    tightness C(Space, Y) = 𝔠 := by
  apply le_antisymm
  · rw [tightness_le_iff aleph0_le_continuum]
    intro A f hf
    exact ⟨A, Subset.rfl, (mk_set_le _).trans (map_bound hy), hf⟩
  obtain ⟨A, ha, hs⟩ := Binary.cover_size
  obtain ⟨B, hb, hc, ht⟩ := subcover_le_tightness hγ
    (isOpen_compl_singleton (x := γ 1)) hn (fun h ↦ h rfl) ha
  exact (hs B hb ht).symm.trans_le hc

theorem self_and_real :
    tightness C(Space, Space) = 𝔠 ∧ tightness C(Space, ℝ) = 𝔠 :=
  ⟨map_tightness size_le (continuous_arm []) (fun h ↦ zero_ne_one (arm_injective _ h)),
    map_tightness mk_real.le (γ := fun t : I ↦ t.val)
      continuous_subtypeVal zero_ne_one⟩

end TopologyByExample.BranchHedgehog
