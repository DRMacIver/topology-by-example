/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Selection
public import TopologyByExample.Spaces.BranchHedgehog.Space

/-!
# Failure of monotone normality at the root

Take one approximation to each tip from its sequence of
thresholds. Some branch encodes all those choices. Along it
the approximations converge to the root while the tips stay
outside a fixed neighbourhood of the root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem tendsto_root {J : Type*} {F : Filter J} {u : J → Space}
    (ha : ∀ v, Tendsto (fun j ↦ coord v (u j)) F (𝓝 0))
    (hb : ∀ h, Tendsto (fun j ↦ watch h (u j)) F (𝓝 0)) :
    Tendsto u F (𝓝 root) := by
  rw [IsInducing.subtypeVal.tendsto_nhds_iff, root_value]
  apply tendsto_pi_nhds.mpr
  rintro (v | h)
  · exact ha v
  exact hb h

/-- The points at the thresholds prescribed by a branch, on the arms along it. -/
def chosen (h : Branch) (n : ℕ) : Space :=
  arm (cut h n) (level (reading h (cut h n)))

theorem converge (h : Branch) : Tendsto (chosen h) atTop (𝓝 root) := by
  apply tendsto_root
  · intro v
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop v.length] with n hn
    have he : v ≠ cut h n := fun e ↦ hn.ne (by simpa using congrArg List.length e)
    simp [chosen, he]
  intro g
  apply tendsto_const_nhds.congr'
  by_cases he : h = g
  · subst g
    refine Eventually.of_forall fun n ↦ ?_
    simp only [chosen, watch_arm, along_on h (mem_range_self n), slope_level]
  filter_upwards [almost_disjoint he] with k hk
  exact (along_off g hk _).symm

theorem not_monotone : ¬ MonotonicallyNormalSpace Space := by
  intro h
  let p (w : Word) := arm w 1
  let A (w : Word) := range (arm w ∘ level)
  have ha (w : Word) : p w ∈ closure (A w) :=
    mem_closure_of_tendsto (((continuous_arm w).tendsto _).comp tendsto_level)
      (Eventually.of_forall fun k ↦ mem_range_self k)
  have hp (w : Word) : p w ≠ root := by
    intro he
    simpa [p] using congrArg (coord w) he
  obtain ⟨s, hs, hm⟩ := selection root p A hp ha
  choose k hk using hs
  obtain ⟨b, hb⟩ := schedule k
  let V := {x : Space | watch b x < 1}
  obtain ⟨W, hw, hx, hj⟩ := hm V (isOpen_lt (continuous_watch b) continuous_const)
    (by simp [V])
  obtain ⟨n, hn⟩ := ((converge b).eventually (hw.mem_nhds hx)).exists
  have hm : s (cut b n) ∈ W := by
    rw [← hk]
    change chosen b n ∈ W at hn
    rw [chosen, hb] at hn
    exact hn
  have ht : watch b (p (cut b n)) < 1 := hj _ hm
  simp only [p, watch_arm, along_on b (mem_range_self n), slope_one, lt_self_iff_false] at ht

end TopologyByExample.BranchHedgehog
