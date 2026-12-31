/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Failure
public import TopologyByExample.Spaces.BranchHedgehog.ArmCharts

/-!
# Uniform control at small heights

Every neighbourhood of the root contains initial segments
of the same positive height on every arm. This lets a single
compact-open test ignore small heights on moving arms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem small_heights {U : Set Space} (hu : U ∈ 𝓝 root) :
    ∃ V ∈ 𝓝 (0 : ℝ), ∀ w (t : I), t.val ∈ V → arm w t ∈ U := by
  let p (z : Word × I) := z.2.val
  let F := comap p (𝓝 (0 : ℝ))
  have hp : Tendsto p F (𝓝 0) := tendsto_comap
  have ht : Tendsto (uncurry arm) F (𝓝 root) := by
    apply tendsto_root
    · intro w
      apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hp
      · exact fun z ↦ (coord_mem _ _).1
      intro z
      change coord w (arm z.1 z.2) ≤ z.2.val
      rw [coord_arm]
      split
      · exact le_rfl
      exact z.2.property.1
    intro h
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hp
    · intro z
      change 0 ≤ along h z.1 z.2
      exact (along_zero h z.1).symm.le.trans (along_mono h z.1 unitInterval.nonneg')
    exact fun z ↦ along_le h z.1 z.2
  obtain ⟨V, hv, hs⟩ := mem_comap.mp (show uncurry arm ⁻¹' U ∈ F from ht hu)
  exact ⟨V, hv, fun w t h ↦ hs (show (w, t) ∈ p ⁻¹' V from h)⟩

theorem small_transfer {K U : Set Space} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ V ∈ 𝓝 (0 : ℝ), ∀ w v (t : I), t.val ∈ V → arm w t ∈ K → arm v t ∈ U := by
  by_cases h : root ∈ K
  · obtain ⟨V, hv, hm⟩ := small_heights (hu.mem_nhds (hs h))
    exact ⟨V, hv, fun _ v t ht _ ↦ hm v t ht⟩
  obtain ⟨V, hv, hm⟩ := small_heights (hk.isClosed.isOpen_compl.mem_nhds h)
  exact ⟨V, hv, fun w _ t ht hx ↦ (hm w t ht hx).elim⟩

/-- A branch coordinate reads the full height on these arms. -/
def Full (h : Branch) := ∀ (n : ℕ) (t : I), watch h (arm (cut h n) t) = t.val

theorem late_arms {h : Branch} (hh : Full h) {K : Set Space} (hk : IsCompact K)
    {V : Set ℝ} (hv : V ∈ 𝓝 0) :
    ∀ᶠ n in atTop, ∀ t, arm (cut h n) t ∈ K → t.val ∈ V := by
  let U := watch h ⁻¹' interior V
  have hu : IsOpen U := isOpen_interior.preimage (continuous_watch h)
  have hr : root ∈ U := by simpa [U] using mem_interior_iff_mem_nhds.mpr hv
  have hs : K ∩ Uᶜ ⊆ ⋃ w, sector w := fun _ hx ↦
    mem_iUnion.mpr (away (fun e ↦ hx.2 (e.symm ▸ hr)))
  obtain ⟨G, hg⟩ := (hk.inter_right hu.isClosed_compl).elim_finite_subcover _ open_sector hs
  have ht : Tendsto (cut h) atTop cofinite := by
    rw [← Nat.cofinite_eq_atTop]
    exact (cut_injective h).tendsto_cofinite
  filter_upwards [ht.eventually G.finite_toSet.eventually_cofinite_notMem] with n hn t hx
  rw [← hh n t]
  apply interior_subset
  by_contra he
  obtain ⟨w, hw, hm⟩ := mem_iUnion₂.mp (hg ⟨hx, he⟩)
  have hd : w ≠ cut h n := fun h' ↦ hn (h' ▸ hw)
  exact hm (by simp [hd])

end TopologyByExample.BranchHedgehog
