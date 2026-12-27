/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.Positivity

/-!
# The density of continuous maps into a metric space

On a compact domain, a continuous map admits finite descriptions at each
precision. Each description pairs some basic open sets with approximate
values from a dense subset of the target. Choosing one map per realized
description yields a dense set of maps for the topology of uniform convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

universe u v

variable {K : Type u} [TopologicalSpace K] [CompactSpace K] {E : Type v} [PseudoMetricSpace E]

/-- A finite family of basic opens covering the domain, each labelled with a
uniform approximation to the values of the map on that open. -/
theorem exists_finite_approximation {B : Set (Set K)} (hb : IsTopologicalBasis B)
    {D : Set E} (hd : Dense D) (f : C(K, E)) {r : ℝ} (hr : 0 < r) :
    ∃ F : Finset (B × D), (∀ x : K, ∃ p ∈ F, x ∈ p.1.val) ∧
      ∀ p ∈ F, ∀ x ∈ p.1.val, dist (f x) p.2.val < r := by
  classical
  have step (x : K) : ∃ p : B × D, x ∈ p.1.val ∧
      ∀ y ∈ p.1.val, dist (f y) p.2.val < r := by
    obtain ⟨d, hdD, hx⟩ := hd.exists_dist_lt (f x) hr
    have hmem : x ∈ f ⁻¹' Metric.ball d r := Metric.mem_ball.mpr hx
    obtain ⟨U, hu, hxu, hs⟩ := hb.exists_subset_of_mem_open hmem
      (Metric.isOpen_ball.preimage f.continuous)
    exact ⟨(⟨U, hu⟩, ⟨d, hdD⟩), hxu, fun _ hy ↦ Metric.mem_ball.mp (hs hy)⟩
  choose p hp hs using step
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ (p x).1.val)
    (fun x ↦ hb.isOpen (p x).1.property) (fun x _ ↦ mem_iUnion.mpr ⟨x, hp x⟩)
  refine ⟨t.image p, fun x ↦ ?_, ?_⟩
  · obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
    exact ⟨p y, Finset.mem_image_of_mem _ hy, hx⟩
  intro q hq
  obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hq
  exact hs x

/-- The density of a continuous map space with compact domain and pseudometric
codomain is bounded by the weight of the domain and density of the codomain. -/
theorem density_continuousMap_le (K : Type u) [TopologicalSpace K] [CompactSpace K]
    (E : Type v) [PseudoMetricSpace E] :
    density C(K, E) ≤ max (lift.{v} (weight K)) (lift.{u} (density E)) := by
  classical
  obtain ⟨B, hb, hb'⟩ := exists_basis_mk_le_weight K
  obtain ⟨D, hd, hd'⟩ := exists_dense_mk_le_density E
  let μ := max (lift.{v} (weight K)) (lift.{u} (density E))
  have hμ : ℵ₀ ≤ μ := (show ℵ₀ ≤ lift.{v} (weight K) by
    simpa using lift_le.{v}.mpr (aleph0_le_weight K)).trans (le_max_left _ _)
  let I := ℕ × Finset (B × D)
  have hi : #I ≤ μ := by
    have hp : #(B × D) ≤ μ := by
      rw [mk_prod]
      exact (mul_le_mul' ((lift_le.mpr hb').trans (le_max_left _ _))
        ((lift_le.mpr hd').trans (le_max_right _ _))).trans_eq (mul_eq_self hμ)
    have hf : #(Finset (B × D)) ≤ μ := by
      rcases finite_or_infinite (B × D) with h | h
      · exact mk_le_aleph0.trans hμ
      exact (mk_finset_of_infinite _).trans_le hp
    unfold I
    rw [mk_prod, mk_nat, lift_aleph0, lift_uzero]
    exact (mul_le_mul' hμ hf).trans_eq (mul_eq_self hμ)
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  let P (i : I) (f : C(K, E)) := ∀ p ∈ i.2, ∀ x ∈ p.1.val, dist (f x) p.2.val < r i.1
  let J := {i : I // ∃ f, P i f}
  choose g hg using fun i : J ↦ i.property
  refine (density_le_iff hμ).mpr ⟨range g, ?_, mk_range_le.trans ((mk_subtype_le _).trans hi)⟩
  intro f
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  have hr : 0 < r n := by unfold r; positivity
  obtain ⟨F, hc, hf⟩ := exists_finite_approximation hb hd f hr
  let i : J := ⟨(n, F), f, hf⟩
  refine ⟨g i, mem_range_self _, lt_of_le_of_lt ?_ (show r n + r n < ε from
    (add_lt_add hn hn).trans_eq (add_halves ε))⟩
  refine (ContinuousMap.dist_le (add_nonneg hr.le hr.le)).mpr fun x ↦ ?_
  obtain ⟨p, hp, hx⟩ := hc x
  exact (dist_triangle_right _ _ p.2.val).trans (add_le_add (hf p hp x hx).le
    (hg i p hp x hx).le)

end TopologyByExample.Cardinals
