/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Preparation
import TopologyByExample.Theorems.ArcAvoidance.Disjoin
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Preparation for the angular sweep

Use ambient disjunction on the grid skeletons viewed in Euclidean
coordinates. Then make the two kinds of extremal contacts affine.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

/-- Grid preparation from single-edge positioning in ambient dimension
at least three. -/
theorem prepare_of_edges (hm : 2 ≤ m) (hw : EdgePosition m)
    {𝒢 : Set (Grid m)} (g : 𝒢.Nonempty)
    (r : Refinable 𝒢) (Q : Grid m) (H : E m ≃ₜ E m)
    (hH : ∃ K : Set (E m), IsCompact K ∧ ∀ x ∉ K, H x = x)
    {O : Set (E m)} (ho : IsOpen O) (hO : ∀ x : V m, ‖x‖ ≤ 1 / 4 → (x, (0 : ℝ)) ∈ O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P ∈ 𝒢, ∃ L : E m ≃ₜ E m, (∀ x ∉ O, L x = x) ∧ (∀ y, dist (L y) y < ε) ∧
      P.Prepared Q (H.trans L) := by
  refine prepare_of_motion hm hw ?_ g r Q H hH ho hO hε
  intro k l hd A B ha hb hA hB G W hW hs a hpos
  let d := heightEquiv m
  have he : IsOpenEmbedding (G ∘ d) := G.isOpenEmbedding.comp d.toHomeomorph.isOpenEmbedding
  have hf : IsOpenEmbedding d := d.toHomeomorph.isOpenEmbedding
  have heq : (G ∘ d) '' (d.symm '' A) = G '' A := by
    rw [image_image]
    simp
  have hfq : d '' (d.symm '' B) = B := by
    rw [image_image]
    simp
  obtain ⟨J, hj, hj', hdis⟩ :=
    ArcAvoidance.move_off_flats_of_three (by omega : 3 ≤ m + 1) hd he hf
      (ha.image d.symm.continuous) (hb.image d.symm.continuous)
      (hA.linear_image d.symm.toLinearEquiv.toLinearMap)
      (hB.linear_image d.symm.toLinearEquiv.toLinearMap)
      hW (by rwa [heq, hfq]) hpos
  rw [heq, hfq] at hdis
  exact ⟨J.map 1, hj 1, hj' 1, hdis⟩

/-- Arbitrarily small preparation supported near the angular cube. -/
theorem prepare (hm : 3 ≤ m) {𝒢 : Set (Grid m)} (g : 𝒢.Nonempty)
    (r : Refinable 𝒢) (Q : Grid m) (H : E m ≃ₜ E m)
    (hH : ∃ K : Set (E m), IsCompact K ∧ ∀ x ∉ K, H x = x)
    {O : Set (E m)} (ho : IsOpen O) (hO : ∀ x : V m, ‖x‖ ≤ 1 / 4 → (x, (0 : ℝ)) ∈ O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P ∈ 𝒢, ∃ L : E m ≃ₜ E m, (∀ x ∉ O, L x = x) ∧ (∀ y, dist (L y) y < ε) ∧
      P.Prepared Q (H.trans L) :=
  prepare_of_edges (by omega) (edge_position hm) g r Q H hH ho hO hε

assert_standard_axioms prepare_of_edges
assert_standard_axioms prepare

end TopologyByExample.FixedPointIndex.Sweep.Grid
