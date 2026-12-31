/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Dilation
public import TopologyByExample.Spaces.BranchHedgehog.Failure
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# One possible limiting branch for each ultrafilter

If the arms of an ultrafilter do not accumulate along a
given branch, a single prefix excludes its tail. At most one
branch can have every prefix cylinder in the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The points whose chosen arm lies outside the tree above a word. -/
def outside (w : Word) : Set Space := {x | ¬ w <+: label x}

theorem guide (u : Ultrafilter Space) :
    ∃ h : Branch, ∀ g, h ≠ g → ∃ n, outside (cut g n) ∈ u := by
  by_cases hex : ∃ h : Branch, ∀ n, outside (cut h n) ∉ u
  · obtain ⟨h, hh⟩ := hex
    refine ⟨h, fun g hn ↦ ?_⟩
    by_contra! hg
    refine hn (funext fun n ↦ ?_)
    have h₁ : (outside (cut h (n + 1)))ᶜ ∈ (u : Filter Space) :=
      Ultrafilter.compl_mem_iff_notMem.mpr (hh _)
    have h₂ : (outside (cut g (n + 1)))ᶜ ∈ (u : Filter Space) :=
      Ultrafilter.compl_mem_iff_notMem.mpr (hg _)
    obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem h₁ h₂)
    exact same_digit (prefixes (w := label x) (not_not.mp hx) (not_not.mp hy))
  push Not at hex
  exact ⟨default, fun g _ ↦ hex g⟩

theorem watch_nonnegative (g : Branch) (x : Space) : 0 ≤ watch g x := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  exact (along_zero _ _).symm.le.trans (along_mono _ _ (bot_le : (0 : I) ≤ t))

/-- Off one prefix cylinder there are only finitely many arms
where the branch coordinate can be nonzero. -/
theorem small_watch {g : Branch} {n : ℕ} {x : Space} (hx : x ∈ outside (cut g n))
    {ε : ℝ} (hε : 0 < ε) (h : ∀ i ∈ Iio n, coord (cut g i) x < ε) :
    watch g x < ε := by
  have he : watch g x = along g (label x) (height (label x) x) :=
    congrArg (watch g) (representation x).symm
  rw [he]
  by_cases hm : label x ∈ range (cut g)
  · obtain ⟨i, hi⟩ := hm
    have hin : i < n := lt_of_not_ge fun hn ↦ hx (hi ▸ cut_prefix g hn)
    apply lt_of_le_of_lt (along_le g _ _)
    change coord (label x) x < ε
    rw [← hi]
    exact h _ hin
  rwa [along_off g hm]

theorem tendsto_watch {F : Filter Space}
    (hc : ∀ v, Tendsto (coord v) F (𝓝 0))
    {g : Branch} {n : ℕ} (hn : outside (cut g n) ∈ F) :
    Tendsto (watch g) F (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hh : ∀ᶠ x in F, ∀ i ∈ Iio n, coord (cut g i) x < ε :=
    (eventually_all_finite (finite_Iio n)).mpr fun i _ ↦
      (hc _).eventually (gt_mem_nhds hε)
  filter_upwards [hn, hh] with x hx ht
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (watch_nonnegative _ _)]
  exact small_watch hx hε ht

end TopologyByExample.BranchHedgehog
