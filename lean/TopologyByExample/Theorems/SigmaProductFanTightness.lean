/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Theorems.CpFan

/-!
# Strong fan tightness of σ-products

The points of a Cantor cube with finitely many nonzero coordinates form a space with countable
strong fan tightness. The proof chooses the points of a convergent sequence from given sets, as in
the proof that the space is Fréchet–Urysohn.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

variable {ι : Type*}

/-- One point from each of countably many sets can be chosen so that the points converge to a
given common point of the closures. -/
theorem fanTightness : FanTightness .one (SigmaProduct ι) := by
  classical
  refine ⟨fun x A hx ↦ ?_⟩
  choose a haA hax using fun n ↦ exists_agree (hx n)
  let g : ℕ → Finset ι := fun n ↦
    Nat.rec (motive := fun _ ↦ Finset ι) (supp x) (fun n F ↦ F ∪ supp (a n F)) n
  have hg0 : g 0 = supp x := rfl
  have hgs : ∀ n, g (n + 1) = g n ∪ supp (a n (g n)) := fun _ ↦ rfl
  have hmono : Monotone g :=
    monotone_nat_of_le_succ fun n ↦ by rw [hgs]; exact Finset.subset_union_left
  refine ⟨fun n ↦ {a n (g n)}, fun n ↦ singleton_subset_iff.2 (haA _ _),
    fun n ↦ CoverGames.Size.allows_singleton _ _, ?_⟩
  refine mem_closure_of_tendsto (f := fun n ↦ a n (g n)) (b := atTop) ?_
    (.of_forall fun n ↦ mem_iUnion.2 ⟨n, rfl⟩)
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  refine tendsto_nhds_of_eventually_eq ?_
  by_cases hi : ∃ m, i ∈ g m
  · obtain ⟨m, hm⟩ := hi
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hax _ _ i (hmono hn hm)
  · push Not at hi
    refine Eventually.of_forall fun n ↦ ?_
    have h0 := hi 0
    have h1 := hi (n + 1)
    rw [hg0, mem_supp] at h0
    rw [hgs, Finset.notMem_union, mem_supp] at h1
    simp_all

end TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube
