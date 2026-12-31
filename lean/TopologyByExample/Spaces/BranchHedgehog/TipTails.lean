/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.ArmCharts
public import TopologyByExample.Spaces.BranchHedgehog.Tips

/-!
# Convergence of almost all branch tails to every root neighbourhood

Each branch gives a sequence of tips with no cluster point.
For each root neighbourhood, all but finitely many branches
eventually have their tips inside it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

/-- The tips of the arms indexed by the initial segments of a branch. -/
def row (h : Branch) (n : ℕ) := tip (cut h n)

theorem avoids (h : Branch) (v : Word) :
    ∀ᶠ n in atTop, coord v (row h n) = 0 := by
  filter_upwards [eventually_gt_atTop v.length] with n hn
  have he : v ≠ cut h n := fun e ↦ hn.ne (by simpa using congrArg List.length e)
  simp [row, tip, he]

theorem escape (h : Branch) (y : Space) :
    ∃ U : Set Space, IsOpen U ∧ y ∈ U ∧ ∀ᶠ n in atTop, row h n ∉ U := by
  by_cases hy : y = root
  · subst y
    refine ⟨_, isOpen_lt (continuous_watch h) (continuous_const (y := (1 : ℝ))),
      by simp, Eventually.of_forall fun n ↦ ?_⟩
    exact (watch_tip h n).not_lt
  obtain ⟨w, hw⟩ := away hy
  exact ⟨_, open_sector w, hw, (avoids h w).mono fun _ hn hx ↦ hx hn⟩

theorem tails (U : Set Space) (hu : U ∈ 𝓝 root) :
    ∀ᶠ h in cofinite, ∀ᶠ n in atTop, row h n ∈ U := by
  let F := (cofinite : Filter Branch).bind (fun h ↦ Filter.map (row h) atTop)
  have hf : Tendsto id F (𝓝 root) := by
    apply tendsto_root
    · intro v
      apply tendsto_const_nhds.congr'
      apply eventually_bind.mpr
      exact Eventually.of_forall fun h ↦ eventually_map.mpr ((avoids h v).mono fun _ he ↦ he.symm)
    intro g
    apply tendsto_const_nhds.congr'
    apply eventually_bind.mpr
    filter_upwards [eventually_cofinite_ne g] with h hh
    apply eventually_map.mpr
    filter_upwards [almost_disjoint hh] with n hn
    exact (along_off g hn _).symm
  exact mem_bind'.mp (show U ∈ F from hf hu)

end TopologyByExample.BranchHedgehog
