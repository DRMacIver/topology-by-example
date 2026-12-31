/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFaceChart
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas

/-!
# Moving a finite collection of box boundaries

If the union of finitely many chart boxes contains the fixed set in its
interior, an arbitrarily small isotopy can clear all the box boundaries
without introducing fixed points on the exterior. Shrinking the boxes a
little now keeps all the fixed points in their open interiors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m n : ℕ} [NeZero m] {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => Fin m → ℝ

/-- Clear the grid boundaries and shrink the boxes, preserving small displacement. -/
theorem move_grid_boundaries (e : Fin n → (V) → X) (he : ∀ i, IsOpenEmbedding (e i))
    (p : Fin n → (V)) (r : Fin n → ℝ)
    (hr : ∀ i, 0 < r i ∧ closedBall (p i) (r i) ⊆ ball 0 (1 / 2))
    (H : Isotopy X)
    (hf : {x | H.map 1 x = x} ⊆ interior (⋃ i, e i '' closedBall (p i) (r i)))
    {ε : ℝ} (hε : 0 < ε) (hd : ∀ t x, dist (H.map t x) x < ε / 2) :
    ∃ G : Isotopy X, (∀ t x, dist (G.map t x) x < ε) ∧
      ∃ b : Fin n → ℝ, (∀ i, 0 < b i ∧ b i < r i) ∧
        ∀ x, G.map 1 x = x → ∃ i, x ∈ e i '' ball (p i) (b i) := by
  let P := (interior (⋃ i, e i '' closedBall (p i) (r i)))ᶜ
  have hP : IsCompact P := isOpen_interior.isClosed_compl.isCompact
  have hn : ∀ x ∈ P, (H.map 1).symm x ≠ x := fun _ hx h ↦
    hx (hf ((H.map 1).symm_apply_eq.mp h).symm)
  obtain ⟨a, ha, hgap⟩ := displacement_gap hP (H.map 1).symm.continuous hn
  let K (i) := e i '' sphere (p i) (r i)
  have hc (i) : IsCompact (K i) := (isCompact_sphere _ _).image (he i).continuous
  have hm (i) : IsotopyAvoidable (K i) :=
    avoid_onFaces_chart (he i) (isCompact_sphere _ _) (onFaces_sphere _ _)
      (sphere_subset_closedBall.trans ((hr i).2.trans (ball_subset_ball (half_lt_self one_pos).le)))
  have hy := IsotopyAvoidable.biUnion Finset.univ (fun i _ ↦ hc i) (fun i _ ↦ hm i)
  obtain ⟨J, -, hJ, hmove⟩ := hy isOpen_univ (subset_univ _) (H.map 1).symm.continuous
    (lt_min ha (half_pos hε))
  let G := J.trans H
  have hfix (x) (hx : G.map 1 x = x) : J.map 1 x = (H.map 1).symm x :=
    (H.map 1).eq_symm_apply.mpr hx
  have hcov (x) (hx : G.map 1 x = x) : x ∈ ⋃ i, e i '' closedBall (p i) (r i) := by
    apply interior_subset
    by_contra hh
    have hl := (lt_min_iff.mp (hJ 1 x)).1
    rw [hfix x hx] at hl
    exact hl.not_ge (hgap x hh)
  let L (i) := closedBall (p i) (r i) ∩ {x | G.map 1 (e i x) = e i x}
  have hL (i) : IsClosed (L i) :=
    isClosed_closedBall.inter (isClosed_eq ((G.map 1).continuous.comp (he i).continuous)
      (he i).continuous)
  have hsub (i) : L i ⊆ ball (p i) (r i) := by
    rintro x ⟨hx, heq⟩
    refine mem_ball.mpr ((mem_closedBall.mp hx).lt_of_ne fun hs ↦ ?_)
    have hi : e i x ∈ K i := mem_image_of_mem _ (mem_sphere.mpr hs)
    exact hmove _ (mem_iUnion₂.mpr ⟨i, Finset.mem_univ _, hi⟩) (hfix _ heq)
  choose b hb hb' using fun i ↦ exists_pos_lt_subset_ball (hr i).1 (hL i) (hsub i)
  refine ⟨G, fun t x ↦ ?_, b, hb, fun x hx ↦ ?_⟩
  · exact (dist_triangle _ (J.map t x) _).trans_lt
      ((add_lt_add (hd t _) (lt_min_iff.mp (hJ t x)).2).trans_eq (add_halves ε))
  · obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp (hcov x hx)
    exact ⟨i, y, hb' i ⟨hy, hx⟩, rfl⟩

end TopologyByExample.FixedPointIndex
