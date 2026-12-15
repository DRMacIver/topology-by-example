/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountNoetherian
public import TopologyByExample.Spaces.CountableCoreProfile
import all TopologyByExample.Spaces.CountableCoreProfile
import all TopologyByExample.Spaces.CountableCoreExampleTopology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Weight and π-weight of the countable branch space

Neighbourhoods at height zero can omit only finitely many of the given
negative-cut branches. However, below the finitely many excluded cuts
of a given basic open set, the exclusions remove only finitely many
points. Rational rays with finite deletions give a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CountableCoreExample

theorem branch_weight : 𝔠 ≤ weight Point := by
  classical
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight Point
  let x (j : ℕ) : Point := ⟨0, 0, j⟩
  let omitted (V : Set Point) := {S : Set ℕ | (∃ j, x j ∈ V) ∧ branch (family S) ⊆ Vᶜ}
  rw [← show #(Set ℕ) = 𝔠 by simp [two_power_aleph0]]
  refine mk_le_of_countable_cover (aleph0_le_weight _) hc (fun b ↦ omitted b.val) ?_ ?_
  · intro b
    by_cases h : ∃ j, x j ∈ b.val
    · obtain ⟨j, hj⟩ := h
      obtain ⟨_, ⟨a, s, F, rfl⟩, hx, hs⟩ :=
        basis.exists_subset_of_mem_open hj (hb.isOpen b.property)
      refine (s.countable_toSet.preimage family_injective).mono ?_
      intro S hS
      by_contra hn
      have ht := (family_cut S).trans_lt
        ((show (-1 : ℝ) < height (x j) by simp [x, height]).trans hx.1)
      have hf := finite_missed (F := F) (s := s) ht hn
      apply infinite_range_of_injective (upper_injective (family S))
      exact hf.subset fun z hz ↦ ⟨.inr hz, fun hu ↦ hS.2 (.inr hz) (hs hu)⟩
    exact (countable_empty).mono fun _ hS ↦ (h hS.1).elim
  intro S
  obtain ⟨j, -, hj⟩ := fresh 0 0 {family S} ∅
  have hn : x j ∉ branch (family S) := hj _ (Finset.mem_singleton_self _)
  obtain ⟨V, hv, hx, hs⟩ := hb.exists_subset_of_mem_open hn (isClosed_branch _).isOpen_compl
  exact ⟨⟨V, hv⟩, ⟨j, hx⟩, fun _ hm hu ↦ hs hu hm⟩

theorem branch_piWeight : piWeight Point = ℵ₀ := by
  classical
  let U (p : ℚ × Finset Point) := basic p.1 ∅ p.2
  refine le_antisymm ((piWeight_le_iff le_rfl).mpr ⟨range U, ⟨?_, ?_⟩,
    mk_range_le.trans mk_le_aleph0⟩) (aleph0_le_piWeight _)
  · rintro _ ⟨⟨q, F⟩, rfl⟩
    obtain ⟨j, hj, hk⟩ := fresh (q - 1) 0 ∅ F
    refine ⟨isOpen_basic _ _ _, ⟨q - 1, 0, j⟩, ?_, hj, hk⟩
    simp [height]
  rintro V ho ⟨x, hx⟩
  obtain ⟨_, ⟨a, s, F, rfl⟩, -, hs⟩ := basis.exists_subset_of_mem_open hx ho
  obtain ⟨b, hb⟩ := (s.finite_toSet.image cut).bddBelow
  obtain ⟨q, -, hq⟩ := exists_rat_btwn
    (show min a b - 1 < min a b from sub_lt_self _ zero_lt_one)
  have hf := s.finite_toSet.biUnion fun k hk ↦ by
    have he := (lt_min_iff.mp hq).2.trans_le (hb (mem_image_of_mem cut hk))
    exact branch_eventually k (p := fun z ↦ q < height z)
      ((lower_tendsto k).eventually_const_lt he) ((upper_tendsto k).eventually_const_lt he)
  refine ⟨_, mem_range_self (q, F ∪ hf.toFinset), ?_⟩
  intro z hz
  have hm := hz.2.1
  simp only [Finset.mem_union, Set.Finite.mem_toFinset, not_or] at hm
  exact hs ⟨hz.1.trans (lt_min_iff.mp hq).1, hm.1, fun k hk hu ↦
    hm.2 (mem_iUnion₂.mpr ⟨k, hk, hu, hz.1.not_gt⟩)⟩

assert_standard_axioms branch_weight
assert_standard_axioms branch_piWeight

end TopologyByExample.Cardinals.Standard
