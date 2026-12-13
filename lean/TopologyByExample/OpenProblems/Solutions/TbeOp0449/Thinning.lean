/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Space

/-!
# Avoiding countably many free ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open Filter Topology TopologicalSpace

/-- A sequence with every real number as a subsequential limit supplies an infinite
set missed by every member of a countable family of free ultrafilters. -/
theorem thinning (s : Set Free) (hs : s.Countable) :
    ∃ t : Set ℕ, t.Infinite ∧ ∀ u ∈ s, ∀ᶠ n in (u.val : Filter ℕ), n ∉ t := by
  classical
  let f (n : ℕ) := denseSeq ℝ n.unpair.2
  let L (u : Free) := limUnder (u.val : Filter ℕ) f
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ L '' s := by
    by_contra! h
    exact not_countable_univ ((hs.image L).mono (fun x _ => h x))
  obtain ⟨x, hx, hxr⟩ := mem_closure_iff_seq_limit.mp (denseRange_denseSeq ℝ r)
  choose k hk using hx
  let g (n : ℕ) := Nat.pair n (k n)
  have hg (n : ℕ) : n ≤ g n := Nat.left_le_pair _ _
  have hfg (n : ℕ) : f (g n) = x n := by simp [f, g, hk]
  refine ⟨range g, ?_, fun u hu => ?_⟩
  · intro hfin
    obtain ⟨b, hb⟩ := hfin.bddAbove
    exact Nat.not_succ_le_self b ((hg _).trans (hb (mem_range_self (b + 1))))
  by_contra h
  have hm : ∀ᶠ n in (u.val : Filter ℕ), n ∈ range g :=
    Ultrafilter.frequently_iff_eventually.mp h
  have ht : Tendsto f (u.val : Filter ℕ) (𝓝 r) := by
    intro v hv
    obtain ⟨b, hb⟩ := eventually_atTop.1 (hxr.eventually hv)
    let B := (Finset.range b).image g
    have ha : ∀ᶠ n in (u.val : Filter ℕ), n ∉ B :=
      (eventually_gt_atTop (B.sup id)).filter_mono u.property |>.mono fun n hn hB =>
        hn.not_ge (Finset.le_sup (f := id) hB)
    change ∀ᶠ n in (u.val : Filter ℕ), f n ∈ v
    filter_upwards [hm, ha] with n hmem hn
    obtain ⟨j, rfl⟩ := hmem
    rw [hfg]
    exact hb j (le_of_not_gt fun hj => hn (Finset.mem_image_of_mem g (Finset.mem_range.mpr hj)))
  exact hr ⟨u, hu, ht.limUnder_eq⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
