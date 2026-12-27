/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactConvex
public import TopologyByExample.Theorems.Banach.Body
public import TopologyByExample.Theorems.Banach.Norming
public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Hilbert cubes in the weak and weak-star topologies

On a weakly compact subset of a separable normed space, a countable
norming family detects the topology. This yields Keller's conclusion
for every infinite-dimensional weakly compact convex set and, in
particular, for positive-radius balls in separable reflexive spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric NormedSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]

/-- A countable family of real-valued continuous functions separates the
points of a separable normed space with its weak topology. -/
theorem exists_weak_separating_family (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] : ∃ g : ℕ → WeakSpace ℝ E → ℝ,
      (∀ n, Continuous (g n)) ∧ (∀ ⦃x y⦄, x ≠ y → ∃ n, g n x ≠ g n y) := by
  obtain ⟨f, -, hf⟩ := exists_norming_sequence E
  let e := (toWeakSpace ℝ E).symm
  refine ⟨fun n x ↦ f n (e x), fun n ↦
    LinearMap.IsWeak.continuous_eval (WeakSpace.pairing ℝ E) (f n), ?_⟩
  intro x y hxy
  obtain ⟨n, hn⟩ := hf (e x - e y) 0 (norm_sub_pos_iff.mpr (e.injective.ne hxy))
  rw [map_sub] at hn
  exact ⟨n, (sub_pos.mp hn).ne'⟩

/-- Every weakly compact subspace of a separable normed space is metrizable. -/
theorem metrizable_of_weaklyCompact {K : Set (WeakSpace ℝ E)} (hk : IsCompact K) :
    MetrizableSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨g, hg, hs⟩ := exists_weak_separating_family E
  exact Metric.PiNatEmbed.TopologicalSpace.MetrizableSpace.of_countable_separating
    (fun n x ↦ g n x) (fun n ↦ (hg n).comp continuous_subtypeVal)
    fun _ _ h ↦ hs (Subtype.val_injective.ne h)

/-- An infinite-dimensional weakly compact convex subset of a separable
normed space is homeomorphic to the Hilbert cube in the weak topology. -/
theorem weaklyCompact_convex_homeomorph_hilbertCube {K : Set (WeakSpace ℝ E)}
    (hk : IsCompact K) (hc : Convex ℝ K) (hi : ¬ FiniteDimensional ℝ (vectorSpan ℝ K)) :
    Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  have := metrizable_of_weaklyCompact hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact compactConvex_homeomorph_hilbertCube hk hc hi

/-- Closed balls of positive radius in a separable infinite-dimensional
reflexive space, with the weak topology. -/
theorem IsReflexive.weak_closedBall_homeomorph_hilbertCube (h : IsReflexive E)
    (hi : ¬ FiniteDimensional ℝ E) (x : E) {r : ℝ} (hr : 0 < r) :
    Nonempty (↥(toWeakSpace ℝ E '' closedBall x r) ≃ₜ (ℕ → unitInterval)) := by
  refine weaklyCompact_convex_homeomorph_hilbertCube (h.isCompact_weak_closedBall x r)
    ((convex_closedBall x r).linear_image (toWeakSpace ℝ E).toLinearMap) ?_
  exact infinite_vectorSpan_of_open_image (L := (toWeakSpace ℝ E).toLinearMap)
    (toWeakSpace ℝ E).injective hi isOpen_ball (nonempty_ball.mpr hr)
    (image_mono ball_subset_closedBall)

/-- The weak-star analogue for compact convex subsets of the dual. -/
theorem weakStarCompact_convex_homeomorph_hilbertCube {K : Set (WeakDual ℝ E)}
    (hk : IsCompact K) (hc : Convex ℝ K) (hi : ¬ FiniteDimensional ℝ (vectorSpan ℝ K)) :
    Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  have : SeparatingDual ℝ (WeakDual ℝ E) := by
    constructor
    intro f hf
    obtain ⟨x, hx⟩ : ∃ x : E, f x ≠ 0 := by
      by_contra! h
      exact hf (DFunLike.ext _ _ h)
    exact ⟨{ toFun g := g x
             map_add' _ _ := rfl
             map_smul' _ _ := rfl
             cont := WeakDual.continuous_eval continuous_id x }, hx⟩
  have := WeakDual.metrizable_of_isCompact ℝ E K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact compactConvex_homeomorph_hilbertCube hk hc hi

omit [SeparableSpace E] in
/-- The continuous dual of an infinite-dimensional normed space
is infinite-dimensional. -/
theorem infiniteDimensional_strongDual (hi : ¬ FiniteDimensional ℝ E) :
    ¬ FiniteDimensional ℝ (StrongDual ℝ E) := by
  intro h
  let L := inclusionInDoubleDualLi (E := E) ℝ
  exact hi (FiniteDimensional.of_injective L.toLinearMap L.injective)

/-- A positive-radius closed ball in the weak-star dual of a separable
infinite-dimensional real normed space is a Hilbert cube. The original
space need not be reflexive or complete. -/
theorem weakDual_closedBall_homeomorph_hilbertCube (hi : ¬ FiniteDimensional ℝ E)
    (x : StrongDual ℝ E) {r : ℝ} (hr : 0 < r) :
    Nonempty (↥(WeakDual.toStrongDual ⁻¹' closedBall x r) ≃ₜ (ℕ → unitInterval)) := by
  refine weakStarCompact_convex_homeomorph_hilbertCube (WeakDual.isCompact_closedBall x r)
    ((convex_closedBall x r).linear_preimage WeakDual.toStrongDual.toLinearMap) ?_
  let e : StrongDual ℝ E ≃ₗ[ℝ] WeakDual ℝ E := StrongDual.toWeakDual
  refine infinite_vectorSpan_of_open_image (L := e.toLinearMap) (U := ball x r) e.injective
    (infiniteDimensional_strongDual hi) isOpen_ball (nonempty_ball.mpr hr) ?_
  rintro _ ⟨y, hy, rfl⟩
  change y ∈ closedBall x r
  exact ball_subset_closedBall hy

end TopologyByExample.Banach
