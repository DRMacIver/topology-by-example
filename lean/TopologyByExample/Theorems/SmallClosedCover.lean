/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic.Linarith

/-!
# Small closed covers of bounded order

A compact metric space of covering dimension at most `d` admits
arbitrarily fine finite closed covers of multiplicity at most `d + 1`
whose interiors still cover. Refine a finite cover by balls, then
shrink once and take closures.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

open Metric

/-- Shrink a small-mesh open refinement of order at most `d + 1`. -/
theorem CoveringDimLe.small_closed_cover {X : Type*} [MetricSpace X] [CompactSpace X]
    {d : ℕ} (hd : CoveringDimLe X d) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (m : ℕ) (D : Fin m → Set X), (∀ i, IsClosed (D i)) ∧
      (⋃ i, interior (D i)) = univ ∧ (∀ x : X, {i : Fin m | x ∈ D i}.ncard ≤ d + 1) ∧
      ∀ i, ∀ x ∈ D i, ∀ y ∈ D i, dist x y < δ := by
  classical
  have hp := half_pos hδ
  obtain ⟨s, _, hs, hc⟩ := (isCompact_univ (X := X)).finite_cover_balls hp
  let := hs.fintype
  let b : Fin (Fintype.card s) → X := fun i ↦ (Fintype.equivFin s).symm i
  have hb : (⋃ i, ball (b i) (δ / 2)) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, h⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    exact mem_iUnion.mpr ⟨Fintype.equivFin s ⟨y, hy⟩, by simpa [b] using h⟩
  obtain ⟨V, ho, hs, hv, hm⟩ := hd _ _ (fun _ ↦ isOpen_ball) hb
  obtain ⟨W, hw, hwo, hsub⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _) hv
  refine ⟨_, fun i ↦ closure (W i), fun _ ↦ isClosed_closure, ?_, ?_, ?_⟩
  · exact univ_subset_iff.mp (hw ▸ show (⋃ i, W i) ⊆ ⋃ i, interior (closure (W i)) from
      iUnion_mono fun i ↦ interior_maximal subset_closure (hwo i))
  · exact fun x ↦ (ncard_le_ncard (fun i h ↦ hsub i h)).trans (hm x)
  · intro i x hx y hy
    have h₁ := mem_ball.mp (hs i (hsub i hx))
    have h₂ := mem_ball.mp (hs i (hsub i hy))
    linarith [dist_triangle_right x y (b i)]

end TopologyByExample
