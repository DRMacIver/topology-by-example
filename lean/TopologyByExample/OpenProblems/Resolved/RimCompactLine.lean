/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.CptLineChart

/-!
# Rim-compact spaces with the weak unique midset property embed in the line

A separable rim-compact metric space in which any two distinct points have at most one equidistant
point is homeomorphic to a subspace of the line. This answers a question of Hattori and Ohta. For
locally compact spaces the result is due to Nadler.

The proof uses the embedding theorem of `LineLimit` for countable families of good functions.
There are two kinds of functions: the characteristic functions of countably many clopen sets, which
separate the points with a one-point quasi-component, and one function for each of the countably
many quasi-components with more than one point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RimCompactLine

/-- A separable rim-finite metric space with the weak unique midset property embeds in the line. -/
theorem exists_isEmbedding_of_rimFinite {X : Type*} [MetricSpace X] [SeparableSpace X]
    (hw : Wump X) (hr : RimFinite X) : ∃ e : X → ℝ, IsEmbedding e := by
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  -- the functions for the nontrivial quasi-components
  let 𝒬 : Set (Set X) := {Q | Q.Nontrivial ∧ ∃ x, quasi x = Q}
  have h𝒬 : 𝒬.Countable := by
    refine PairwiseDisjoint.countable_of_nonempty_interior (s := fun Q : Set X ↦ Q) ?_ ?_
    · rintro _ ⟨-, x, rfl⟩ _ ⟨-, y, rfl⟩ hxy
      refine disjoint_left.2 fun z hz hz' ↦ hxy ?_
      rw [← quasi_eq_of_mem hz, ← quasi_eq_of_mem hz']
    · rintro _ ⟨h, x, rfl⟩
      exact nonempty_interior_quasi hw hr h
  have hchart (Q : Set X) : ∃ h : X → ℝ, Q ∈ 𝒬 →
      Continuous h ∧ Good h ∧ ∀ c ∈ Q, ∀ W ∈ 𝓝 c, Sep h c W := by
    by_cases hQ : Q ∈ 𝒬
    · obtain ⟨h1, x, rfl⟩ := hQ
      obtain ⟨h, h2⟩ := exists_chart hw hr h1
      exact ⟨h, fun _ ↦ h2⟩
    · exact ⟨fun _ ↦ 0, fun h ↦ absurd h hQ⟩
  choose chart hchart using hchart
  -- the clopen sets
  have hclopen (n : ℕ) (x : X) : ∃ K : Set X, x ∈ K ∧ K ⊆ Metric.ball x (1 / ((n : ℝ) + 1) / 2) ∧
      IsOpen K ∧ (¬ (quasi x).Nontrivial → IsClopen K) := by
    obtain ⟨N, hN, hxN, hNW, hNQ⟩ := exists_frontier_subset_quasi hr
      (Metric.ball_mem_nhds x (show 0 < 1 / ((n : ℝ) + 1) / 2 by positivity))
    refine ⟨N, hxN, hNW, hN, fun h ↦ isClopen_iff_frontier_eq_empty.2 ?_⟩
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    have h1 : y = x := not_nontrivial_iff.1 h (hNQ hy) (mem_quasi_self x)
    rw [hN.frontier_eq] at hy
    exact hy.2 (h1 ▸ hxN)
  choose K hxK hKb hKo hKc using hclopen
  let T : Set X := {x | ¬ (quasi x).Nontrivial}
  have hT (n : ℕ) := isOpen_biUnion_countable T (K n) fun x _ ↦ hKo n x
  choose S hST hSc hSU using hT
  -- the family of functions
  let H : Set (X → ℝ) := chart '' 𝒬 ∪ ⋃ n, (fun x ↦ (K n x).indicator 1) '' S n
  refine exists_isEmbedding_real (H := H)
    ((h𝒬.image _).union (countable_iUnion fun n ↦ (hSc n).image _)) ?_ ?_ fun x W hW ↦ ?_
  · rintro h (⟨Q, hQ, rfl⟩ | h1)
    · exact (hchart Q hQ).1
    · obtain ⟨n, t, ht, rfl⟩ := mem_iUnion.1 h1
      exact continuous_one.indicator fun a ha ↦ by
        rw [(hKc n t (hST n ht)).frontier_eq] at ha
        exact absurd ha (notMem_empty a)
  · rintro h (⟨Q, hQ, rfl⟩ | h1)
    · exact (hchart Q hQ).2.1
    · obtain ⟨n, t, ht, rfl⟩ := mem_iUnion.1 h1
      refine fun y ↦ Or.inl ⟨1, one_pos, fun z hz ↦ ?_⟩
      change (K n t).indicator 1 z = (K n t).indicator 1 y
      by_cases h1 : z ∈ K n t <;> by_cases h2 : y ∈ K n t <;> simp [h1, h2] at hz ⊢
  · by_cases hx : (quasi x).Nontrivial
    · have hQ : quasi x ∈ 𝒬 := ⟨hx, x, rfl⟩
      exact ⟨_, Or.inl (mem_image_of_mem _ hQ), (hchart _ hQ).2.2 x (mem_quasi_self x) W hW⟩
    · obtain ⟨ε, hε, hεW⟩ := Metric.mem_nhds_iff.1 hW
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      have h1 : x ∈ ⋃ t ∈ S n, K n t := by
        rw [hSU n]
        exact mem_biUnion (show x ∈ T from hx) (hxK n x)
      obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 h1
      refine ⟨_, Or.inr (mem_iUnion.2 ⟨n, mem_image_of_mem _ ht⟩), 1, one_pos, fun y hy ↦ hεW ?_⟩
      have hyt : y ∈ K n t := by
        by_contra h2
        simp [hxt, h2] at hy
      have h2 := Metric.mem_ball.1 (hKb n t hxt)
      have h3 := Metric.mem_ball.1 (hKb n t hyt)
      rw [Metric.mem_ball]
      linarith [dist_triangle_right y x t]

/-- Every separable rim-compact metric space with the weak unique midset property embeds in the
line. -/
theorem op4298 : PearlTopologyProceedings1.PearlBB02RimCompactSeparableMetricWumpEmbedsReal := by
  intro X _ _ hrc hw
  have hw' : Wump X := fun x y p q hxy hp hq ↦ hw x y p q hxy
    (by rwa [dist_comm x, dist_comm y]) (by rwa [dist_comm x, dist_comm y])
  exact exists_isEmbedding_of_rimFinite hw' (rimFinite hw' hrc)

end TopologyByExample.OpenProblems.Resolved.RimCompactLine
