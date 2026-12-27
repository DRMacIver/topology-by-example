/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialInverseLimit
public import Mathlib.Topology.Metrizable.Uniformity
import TopologyByExample.Theorems.GraphApproxCovers
import TopologyByExample.Theorems.TinyBundle037
import TopologyByExample.Theorems.SparseTwin011

/-!
# Chainability of nontrivial inverse limits of intervals

No surjectivity hypothesis on the bonds is needed. A sufficiently late
coordinate projection has small fibres and nondegenerate range. Its range
is therefore an arc, and we may replace it by the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open SequentialInverseLimit Metric unitInterval

/-- An inverse limit with every stage the closed unit interval. -/
abbrev IntervalLimit (g : ℕ → C(I, I)) := Limit (X := fun _ ↦ I) g

/-- A compatible metric on the interval limit. -/
abbrev intervalMetric (g : ℕ → C(I, I)) : MetricSpace (IntervalLimit g) :=
  TopologicalSpace.metrizableSpaceMetric _

/-- Every nontrivial inverse limit of intervals admits surjective interval maps
with arbitrarily small fibres. -/
theorem interval_fibres (g : ℕ → C(I, I)) [Nontrivial (IntervalLimit g)] :
    letI := intervalMetric g
    ∀ ε : ℝ, 0 < ε → ∃ q : C(IntervalLimit g, I), Surjective q ∧
      ∀ x y, q x = q y → dist x y < ε := by
  let := intervalMetric g
  intro ε hε
  obtain ⟨a, b, hab⟩ := exists_pair_ne (IntervalLimit g)
  let δ := min ε (dist a b)
  have hδ : 0 < δ := lt_min hε (dist_pos.mpr hab)
  let p := projection (X := fun _ ↦ I) g
  obtain ⟨N, hN⟩ := GraphApprox.eventually_fibres (Y := fun _ ↦ I) p
    (fun hij ↦ projection_eq_of_le (X := fun _ ↦ I) g hij)
    (fun h ↦ Subtype.ext (funext h))
    (fun x ↦ ball x (δ / 2)) (fun _ ↦ isOpen_ball)
    (fun x ↦ ⟨x, mem_ball_self (half_pos hδ)⟩)
  have small (x y : IntervalLimit g) (hxy : p N x = p N y) : dist x y < δ := by
    obtain ⟨z, hz⟩ := hN N le_rfl y
    exact (dist_triangle_right x y z).trans_lt
      ((add_lt_add (mem_ball.mp (hz x hxy)) (mem_ball.mp (hz y rfl))).trans_eq (add_halves δ))
  have hne : p N a ≠ p N b :=
    fun he ↦ (small _ _ he).not_ge (min_le_right _ _)
  let := isCompact_iff_compactSpace.mp (isCompact_range (p N).continuous)
  let := isConnected_iff_connectedSpace.mp (isConnected_range (p N).continuous)
  let : Nontrivial (range (p N)) := ⟨rangeFactorization (p N) a, rangeFactorization (p N) b,
    fun he ↦ hne (congrArg Subtype.val he)⟩
  obtain ⟨e⟩ := exists_homeomorph_unitInterval_of_injective_real
    (f := fun x : range (p N) ↦ x.val.val) (by fun_prop)
    (fun _ _ h ↦ Subtype.ext (Subtype.ext h))
  refine ⟨⟨e ∘ rangeFactorization (p N), e.continuous.comp ((p N).continuous.subtype_mk _)⟩,
    e.surjective.comp rangeFactorization_surjective, ?_⟩
  intro x y h
  have he : rangeFactorization (p N) x = rangeFactorization (p N) y := e.injective h
  exact (small x y (congrArg Subtype.val he)).trans_le (min_le_left _ _)

end TopologyByExample.Hoehn
