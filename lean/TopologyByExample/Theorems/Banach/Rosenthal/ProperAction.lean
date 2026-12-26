/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.HolderProper
public import TopologyByExample.Theorems.Banach.Universal.InvariantMetric

/-!
# Actions with dense proper difference span

A second countable Hausdorff group containing an infinite discrete subgroup
has a strongly continuous action by isometries on a separable real Banach
space for which the algebraic difference span is dense and proper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {D : Type*} [Group D] [TopologicalSpace D] [DiscreteTopology D] [Infinite D]

/-- An infinite discrete subgroup supplies a separated sequence in every
compatible right invariant metric. -/
theorem exists_separated_of_discrete_subgroup {G : Type*} [Group G] [MetricSpace G]
    (hd : ∀ x y z : G, dist (x * z) (y * z) = dist x y)
    (e : D →* G) (he : IsEmbedding e) :
    ∃ (a : ℕ → G) (r : ℝ), 0 < r ∧ ∀ i j, i ≠ j → 2 * r ≤ dist (a i) (a j) := by
  obtain ⟨W, hw, hW⟩ := he.isInducing.isOpen_iff.mp (isOpen_discrete ({1} : Set D))
  have h₁ : (1 : G) ∈ W := by
    have h : (1 : D) ∈ e ⁻¹' W := hW.symm ▸ mem_singleton _
    simpa using h
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.mp hw 1 h₁
  let b := Infinite.natEmbedding D
  refine ⟨e ∘ b, δ / 2, half_pos hδ, fun i j hij ↦ ?_⟩
  rw [mul_div_cancel₀ _ (by norm_num : (2 : ℝ) ≠ 0)]
  by_contra! h
  have hh : b i * (b j)⁻¹ ∈ e ⁻¹' W := by
    apply hsub
    rw [Metric.mem_ball, map_mul, map_inv]
    simpa using (hd (e (b i)) (e (b j)) (e (b j))⁻¹).trans_lt h
  rw [hW] at hh
  exact hij (b.injective (mul_inv_eq_one.mp hh))

universe u

/-- A separable Banach space carrying an isometric action whose difference
span is dense and proper. -/
theorem exists_action_of_discrete_subgroup {G : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [SecondCountableTopology G]
    (e : D →* G) (he : IsEmbedding e) :
    ∃ (E : Type u) (_ : NormedAddCommGroup E) (_ : NormedSpace ℝ E)
      (π : StrongLinearAction G E), PolishSpace E ∧ CompleteSpace E ∧
        Dense (π.differenceSpan : Set E) ∧ π.differenceSpan ≠ ⊤ := by
  obtain ⟨m, rfl, hb, hd⟩ := exists_rightInvariantMetric G
  obtain ⟨a, r, hr, ha⟩ := exists_separated_of_discrete_subgroup hd e he
  exact ⟨HolderAtoms.space G, inferInstance, inferInstance, HolderAtoms.action hd hb,
    HolderAtoms.polishSpace G, HolderAtoms.completeSpace G,
    HolderAtoms.dense_differenceSpan hd hb, HolderAtoms.differenceSpan_ne_top hd hb hr ha⟩

end TopologyByExample.Banach
