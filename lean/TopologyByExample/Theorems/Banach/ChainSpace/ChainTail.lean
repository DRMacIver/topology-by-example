/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.ChainProjection
public import TopologyByExample.Theorems.Banach.ChainSpace.ChainTailEstimate

/-!
# Convergence of finite coordinate projections

If a family has small tails outside each upper cone then it has small
tails everywhere. This gives convergence in norm of finite truncations
and a convergent expansion in terms of the unit vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Banach.ChainSpace

variable {I : Type*} [PartialOrder I] {x : ChainSpace I}

/-- Uniform tail estimates outside individual upper cones suffice. -/
theorem smallTails_univ (h : ∀ i : I, SmallTails x (Ici i)ᶜ) : SmallTails x univ := by
  classical
  intro ε hε
  obtain ⟨s, -, -, hs⟩ := exists_chain_small_extension x univ (half_pos hε)
  let B := ⋃ i ∈ s, (Ici i)ᶜ
  have hB : SmallTails x B := smallTails_biUnion s _ fun i _ ↦ h i
  obtain ⟨t, ht⟩ := hB _ (half_pos hε)
  refine ⟨s ∪ t, fun u hu _ hd ↦ ?_⟩
  rw [Finset.disjoint_union_left] at hd
  have h₁ := ht (u.filter (· ∈ B)) (IsChain.mono (Finset.filter_subset _ _) hu)
    (fun _ hi ↦ (Finset.mem_filter.mp hi).2) (hd.2.mono_right (Finset.filter_subset ..))
  have h₂ := hs (u.filter (· ∉ B)) (IsChain.mono (Finset.filter_subset _ _) hu)
    (subset_univ _) (hd.1.mono_right (Finset.filter_subset ..)) (by
      intro i hi j hj
      exact Or.inl (of_not_not fun hn ↦
        (Finset.mem_filter.mp hj).2 (mem_iUnion₂.mpr ⟨i, hi, hn⟩)))
  rw [← Finset.sum_filter_add_sum_filter_not u (· ∈ B)]
  exact (add_lt_add h₁ h₂).trans_eq (add_halves _)

/-- Small tails give convergence of the net of all finite projections. -/
theorem SmallTails.tendsto_truncate (h : SmallTails x univ) :
    Tendsto (fun s ↦ truncate s x) atTop (𝓝 x) := by
  classical
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨s, hs⟩ := h _ (half_pos (pow_pos hε 2))
  filter_upwards [eventually_ge_atTop s] with t ht
  rw [dist_comm, dist_eq_norm]
  have hb : ‖x - truncate t x‖ ^ 2 ≤ ε ^ 2 / 2 := by
    apply norm_sq_le
    intro u hu
    have hd : Disjoint s (u.filter (· ∉ t)) :=
      Finset.disjoint_left.mpr fun _ hi hj ↦ (Finset.mem_filter.mp hj).2 (ht hi)
    have he := hs _ (IsChain.mono (Finset.filter_subset ..) hu) (subset_univ _) hd
    rw [Finset.sum_filter] at he
    refine le_of_eq_of_le (Finset.sum_congr rfl fun i _ ↦ ?_) he.le
    by_cases hi : i ∈ t <;> simp [hi]
  exact lt_of_not_ge fun hg ↦
    (half_lt_self (pow_pos hε 2)).not_ge ((pow_le_pow_left₀ hε.le hg _).trans hb)

/-- The canonical expansion in unit vectors is unconditionally convergent. -/
theorem SmallTails.hasSum (h : SmallTails x univ) : HasSum (fun i ↦ x i • single i) x :=
  h.tendsto_truncate

end TopologyByExample.Banach.ChainSpace
