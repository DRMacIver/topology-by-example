/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.BarrierGroup
public import TopologyByExample.Theorems.Banach.Reflexivity.ShuffleTest
public import TopologyByExample.Theorems.Banach.Reflexivity.StepWords
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Obstructions to universal reflexively represented groups

For every reflexively represented Polish group there is a complete
separable group with stable norm that fails to embed in it. Apply the
well-founded construction simultaneously to a countable neighbourhood
base and all word lengths. An embedding would force one of the tests
to pass on every finite sup block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Multiplicative Metric
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.SequenceTest

variable {E G : Type*} [NormedAddCommGroup E] [Group G] {N U : Set G} {k : ℕ} {c : ℝ}

private theorem signed_comp {H : Type*} [Group H] (φ : H →* G) (s : ℕ → H) (b : Bool) (i : ℕ) :
    signed (φ ∘ s) b i = φ (signed s b i) := by
  cases b <;> simp [signed]

/-- A homomorphism sending the small ball into N and the complement
of the large ball outside U passes the corresponding shuffle tests. -/
theorem passes_shuffleTest (φ : Multiplicative E →* G) (hc : 0 ≤ c) (hk : 0 < k)
    (hN : ∀ x, ‖x.toAdd‖ ≤ c → φ x ∈ N)
    (hU : ∀ x, φ x ∈ U → ‖x.toAdd‖ < k * c) : Passes (shuffleTest N U k) c φ := by
  intro n f hf
  let ψ := φ.comp (AddMonoidHom.toMultiplicative f)
  let s := steps c n
  change (ψ ∘ s) ∈ shuffleTest N U k n
  have hi : (ψ ∘ s)⁻¹ = ψ ∘ s⁻¹ := funext fun i ↦ (map_inv ψ (s i)).symm
  refine ⟨fun a b i j ↦ ?_, fun ns hl hp hn ↦ ?_⟩
  · rw [signed_comp, signed_comp]
    exact (Commute.all _ _).map ψ
  · rw [hi, ← map_altWord (fun t ↦ ψ ∘ t), ← map_blockWord (fun t ↦ ψ ∘ t),
      ← map_wordProd, ← map_wordProd]
    constructor
    · apply hN
      change ‖f (wordProd (altWord s s⁻¹ k) ns).toAdd‖ ≤ c
      rw [hf]
      exact norm_alternating_le hc hl hp
    · intro h
      have h' := hU _ h
      change ‖f (wordProd (blockWord s s⁻¹ k) ns).toAdd‖ < k * c at h'
      rw [hf] at h'
      exact (grouped_le_norm c hk hl hp hn).not_gt h'

private theorem exists_scale {G : Type*} [Group G] [MetricSpace G]
    (φ : Multiplicative E →* G) (he : IsEmbedding φ)
    (N : ℕ → Set G) (hn : ∀ i, N i ∈ 𝓝 1) :
    ∃ i j : ℕ, Passes (shuffleTest (N i) (ball 1 (1 / (i + 1 : ℝ))) (j + 1))
      (1 / (j + 1 : ℝ)) φ := by
  have h₀ : toAdd ⁻¹' ball (0 : E) 1 ∈ 𝓝 (1 : Multiplicative E) :=
    ball_mem_nhds (0 : E) one_pos
  rw [he.isInducing.nhds_eq_comap, map_one, mem_comap] at h₀
  obtain ⟨W, hw, hW⟩ := h₀
  obtain ⟨δ, hδ, hb⟩ := Metric.mem_nhds_iff.mp hw
  obtain ⟨i, hi⟩ := exists_nat_one_div_lt hδ
  have h₁ : φ ⁻¹' N i ∈ 𝓝 (1 : Multiplicative E) :=
    he.continuous.continuousAt (by rw [map_one]; exact hn i)
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp
    (show ofAdd ⁻¹' (φ ⁻¹' N i) ∈ 𝓝 (0 : E) from h₁)
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt hε
  refine ⟨i, j, passes_shuffleTest φ (by positivity) (Nat.succ_pos _) ?_ ?_⟩
  · exact fun x hx ↦ hs (mem_ball_zero_iff.mpr (hx.trans_lt hj))
  · intro x hx
    have hsmall : ‖x.toAdd‖ < 1 := mem_ball_zero_iff.mp (hW (hb (ball_subset_ball hi.le hx)))
    rwa [Nat.cast_succ, mul_one_div, div_self (by positivity)]

/-- No reflexively represented Polish group contains every complete
separable stable normed group. -/
theorem exists_stableGroup_not_isEmbedding [TopologicalSpace G] [PolishSpace G]
    [IsTopologicalGroup G] {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (π : StrongLinearAction G V) (hV : IsReflexive V) (he : IsEmbedding fun g x ↦ π.act g x) :
    ∃ E : StableGroup, ∀ φ : Multiplicative E.Carrier →* G, ¬IsEmbedding φ := by
  let := upgradeIsCompletelyMetrizable G
  let U (i : ℕ) := ball (1 : G) (1 / (i + 1 : ℝ))
  choose N hn ht using fun i ↦ exists_shuffleTest π hV he (U := U i) isOpen_ball
    (mem_ball_self (by positivity))
  obtain ⟨E, hE⟩ := exists_group_forall (fun p : ℕ × ℕ ↦ ht p.1 (p.2 + 1))
    (fun p ↦ 1 / (p.2 + 1 : ℝ))
  refine ⟨E, fun φ hφ ↦ ?_⟩
  obtain ⟨i, j, h⟩ := exists_scale φ hφ N hn
  exact hE φ (i, j) h

end TopologyByExample.Banach.SequenceTest
