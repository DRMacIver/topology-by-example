/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceDiscCover
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A smooth atlas for a compact topological surface

Choose finitely many chart discs with interiors covering the
surface. The extension over a single disc preserves the existence
of a smooth atlas on a neighbourhood of the region already covered.
No choice of transverse boundaries is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

variable {X : Type*} [TopologicalSpace X]

private theorem chart_through {x : X} {e : Chart X} (he : x ∈ e.source) :
    ∃ j : ℂ → X, IsOpenEmbedding j ∧ j 0 = x := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source he))
  let b := OpenPartialHomeomorph.univBall (e x) r
  let d := b.trans e.symm
  have hd : d.source = univ := by
    apply eq_univ_of_forall
    intro z
    have hz : z ∈ b.source := by simp only [b, OpenPartialHomeomorph.univBall_source, mem_univ]
    refine ⟨hz, hs ?_⟩
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact b.map_source hz
  refine ⟨d, d.isOpenEmbedding hd, ?_⟩
  change e.symm (b 0) = x
  rw [show b 0 = e x from OpenPartialHomeomorph.univBall_apply_zero _ _, e.left_inv he]

variable [T2Space X]

private theorem finite_disc_cover {ι : Type*} {j : ι → ℂ → X}
    (he : ∀ x, IsOpenEmbedding (j x))
    {F : Set ι} (hf : F.Finite) : Smoothed (⋃ x ∈ F, j x '' closedBall 0 1) := by
  induction F, hf using Set.Finite.induction_on with
  | empty => simpa using (smoothed_empty (X := X))
  | @insert x F _ hf ih =>
    rw [biUnion_insert, union_comm]
    exact ih.closed_disc (hf.isCompact_biUnion (fun y _ ↦
      (isCompact_closedBall _ _).image (he y).continuous)) (he x)

/-- Every compact set with a plane chart at each point has a neighbourhood
with an atlas whose coordinate changes are twice continuously differentiable. -/
theorem Smoothed.of_compact {K : Set X} (hk : IsCompact K)
    (h : ∀ x ∈ K, ∃ e : Chart X, x ∈ e.source) : Smoothed K := by
  have he (x : K) : ∃ j : ℂ → X, IsOpenEmbedding j ∧ j 0 = x := by
    obtain ⟨e, hx⟩ := h _ x.property
    exact chart_through hx
  choose j hj h0 using he
  have hc : K ⊆ ⋃ x : K, j x '' ball 0 1 := by
    intro x hx
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, 0, mem_ball_self zero_lt_one, h0 _⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ (fun x ↦ (hj x).isOpenMap _ isOpen_ball) hc
  exact (finite_disc_cover hj F.finite_toSet).mono
    (hF.trans (iUnion₂_mono fun _ _ ↦ image_mono ball_subset_closedBall))

/-- A compact Hausdorff surface has an atlas of class C². -/
theorem compact_surface [CompactSpace X] (h : ∀ x : X, ∃ e : Chart X, x ∈ e.source) :
    Smoothed (univ : Set X) :=
  Smoothed.of_compact isCompact_univ (fun x _ ↦ h x)

assert_standard_axioms Smoothed.of_compact
assert_standard_axioms compact_surface

end TopologyByExample.FixedPointIndex.Surface
