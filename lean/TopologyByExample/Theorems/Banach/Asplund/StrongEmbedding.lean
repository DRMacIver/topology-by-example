/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Uniform
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.MetricSpace.Isometry

/-!
# Embeddings in the strong operator topology

For a strongly continuous isometric action, the homomorphism into the
isometry group is a topological embedding exactly when it is injective
and finitely many tests on vectors suffice at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology Metric

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E]

/-- If a family of vector-valued functions induces the topology, finitely many
tests with a common radius suffice in each neighbourhood. -/
theorem exists_finite_tests {X I : Type*} [TopologicalSpace X] {f : X → I → E}
    (hf : IsInducing f) {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ (F : Finset I) (ε : ℝ), 0 < ε ∧ ∀ y, (∀ i ∈ F, ‖f y i - f x i‖ < ε) → y ∈ U := by
  rw [hf.nhds_eq_comap] at hU
  obtain ⟨s, hs, hsub⟩ := hU
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨F, V, hV, hVs⟩ := hs
  have h : (⋂ i ∈ F, (fun v : E ↦ v + f x i) ⁻¹' V i) ∈ 𝓝 (0 : E) := by
    refine (biInter_finset_mem F).mpr fun i _ ↦ ?_
    apply (continuous_add_const (f x i)).continuousAt.preimage_mem_nhds
    simpa only [zero_add] using hV i
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp h
  refine ⟨F, ε, hε, fun y hy ↦ hsub (hVs ?_)⟩
  intro i hi
  have hm := mem_iInter₂.mp (hball (mem_ball_zero_iff.mpr (hy i hi))) i hi
  simpa only [mem_preimage, sub_add_cancel] using hm

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- For a strongly continuous isometric action, control of neighbourhoods of
the identity by finite tests characterizes a topological embedding. -/
theorem isEmbedding_iff_finite_tests {π : G → E → E}
    (h₁ : ∀ x, π 1 x = x) (hmul : ∀ a b x, π (a * b) x = π a (π b x))
    (hi : ∀ a, Isometry (π a)) (hc : ∀ x, Continuous fun g ↦ π g x) :
    IsEmbedding π ↔ Injective π ∧
      ∀ U : Set G, IsOpen U → 1 ∈ U →
        ∃ (F : Finset E) (ε : ℝ), 0 < ε ∧ ∀ g, (∀ v ∈ F, ‖π g v - v‖ < ε) → g ∈ U := by
  constructor
  · intro h
    refine ⟨h.injective, fun U ho hu ↦ ?_⟩
    simpa only [h₁] using exists_finite_tests h.isInducing (ho.mem_nhds hu)
  rintro ⟨hinj, h⟩
  refine ⟨isInducing_iff_nhds.mpr fun g ↦ le_antisymm ((continuous_pi hc).tendsto g).le_comap
    ?_, hinj⟩
  intro U hU
  obtain ⟨V, hVU, ho, hg⟩ := mem_nhds_iff.mp hU
  obtain ⟨F, ε, hε, hF⟩ := h ((g * ·) ⁻¹' V) (ho.preimage (continuous_const_mul g))
    (by simpa only [mem_preimage, mul_one] using hg)
  refine ⟨Set.pi (F : Set E) (fun v ↦ ball (π g v) ε), ?_, fun y hy ↦ hVU ?_⟩
  · rw [nhds_pi]
    exact pi_mem_pi F.finite_toSet fun _ _ ↦ ball_mem_nhds _ hε
  · have hmem : g * (g⁻¹ * y) ∈ V := by
      refine hF (g⁻¹ * y) fun v hv ↦ ?_
      rw [← dist_eq_norm, ← (hi g).dist_eq, ← hmul, mul_inv_cancel_left]
      exact mem_ball.mp (hy v hv)
    rwa [mul_inv_cancel_left] at hmem

end TopologyByExample.Banach
