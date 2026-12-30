/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Failure
public import TopologyByExample.Theorems.BranchHedgehog.Criterion
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The tips obstruct property α₂

The tips indexed by immediate successors of any fixed
word converge to the root. Every branch of this tree of
sequences is detected by its own coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The endpoint of an arm at height one. -/
def tip (w : Word) := arm w 1

theorem tip_injective : Injective tip := by
  intro w v he
  by_contra hn
  simpa [tip, hn] using congrArg (coord w) he

theorem snoc_injective (w : Word) : Injective (fun n : ℕ ↦ w ++ [n]) := by
  intro n m he
  simpa using congrArg List.getLast? he

theorem snoc_avoid (w v : Word) : ∀ᶠ n : ℕ in atTop, w ++ [n] ≠ v := by
  by_cases hv : ∃ m, w ++ [m] = v
  · obtain ⟨m, rfl⟩ := hv
    filter_upwards [eventually_gt_atTop m] with n hn
    exact fun e ↦ hn.ne' (snoc_injective w e)
  exact Eventually.of_forall fun n e ↦ hv ⟨n, e⟩

theorem children_converge (w : Word) :
    Tendsto (fun n ↦ tip (w ++ [n])) atTop (𝓝 root) := by
  apply tendsto_root
  · intro v
    apply tendsto_const_nhds.congr'
    filter_upwards [snoc_avoid w v] with n hn
    simp [tip, hn.symm]
  intro h
  apply tendsto_const_nhds.congr'
  filter_upwards [snoc_avoid w (cut h (w.length + 1))] with n hn
  apply Eq.symm
  apply along_off
  rintro ⟨m, he⟩
  have hm : m = w.length + 1 := by simpa using congrArg List.length he
  exact hn (hm ▸ he.symm)

theorem watch_tip (h : Branch) (n : ℕ) : watch h (tip (cut h n)) = 1 := by
  simp only [tip, watch_arm, along_on h (mem_range_self n), slope_one]

theorem not_alpha_two : ¬ Alpha.Space .two Space := by
  intro ha
  let f (w : Word) (n : ℕ) := tip (w ++ [n])
  have hf (w : Word) : (range (f w)).Infinite ∧ Alpha.Converges root (range (f w)) := by
    refine ⟨infinite_range_of_injective (tip_injective.comp (snoc_injective w)), ?_⟩
    intro U hu
    obtain ⟨m, hm⟩ := eventually_atTop.1 (children_converge w hu)
    refine ((finite_Iio m).image (f w)).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hn (hm n h), rfl⟩
  obtain ⟨h, hh⟩ := find_branch ha root f hf
  obtain ⟨n, hn⟩ := (hh.eventually ((isOpen_lt (continuous_watch h)
    (continuous_const (y := (1 : ℝ)))).mem_nhds (show watch h root < 1 by simp))).exists
  exact (watch_tip h (n + 1)).not_lt hn

end TopologyByExample.BranchHedgehog
