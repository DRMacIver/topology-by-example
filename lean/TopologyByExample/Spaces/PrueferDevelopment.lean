/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCharts
public import TopologyByExample.Theorems.Develop

/-!
# A development of the Prüfer surfaces

At interior points the stars eventually involve only interior balls.
At a boundary point every ball containing it is in the same chart.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology Metric
open OpenProblems.Solutions.Sweep30E1

variable {A : Set ℝ}

private def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem radius_pos (n : ℕ) : 0 < radius n := Nat.one_div_pos_of_nat

private def cell (n : ℕ) (p : Space A) : Set (Space A) :=
  match p with
  | ⟨.upper x y hy, _⟩ => sky A '' ball (x / y, ⟨y, hy⟩) (radius n)
  | ⟨.bdy a u, ha⟩ => patch (A := A) ⟨a, ha⟩ '' ball (u, ⟨0, le_rfl⟩) (radius n)

private theorem cell_sky (n : ℕ) (p : Upper) :
    cell n (sky A p) = sky A '' ball p (radius n) := by
  have h : 0 < (p.2 : ℝ) := p.2.property
  simp [cell, sky, h.ne']

private theorem cell_edge (n : ℕ) (a : A) (u : ℝ) :
    cell n (edge a u) = patch a '' ball (u, ⟨0, le_rfl⟩) (radius n) := rfl

private theorem cell_open (n : ℕ) (p : Space A) : IsOpen (cell n p) ∧ p ∈ cell n p := by
  rcases cases_space p with ⟨x, rfl⟩ | ⟨a, u, rfl⟩
  · rw [cell_sky]
    exact ⟨(isOpenEmbedding_sky A).isOpenMap _ isOpen_ball,
      mem_image_of_mem _ (mem_ball_self (radius_pos n))⟩
  rw [cell_edge]
  exact ⟨(isOpenEmbedding_patch a).isOpenMap _ isOpen_ball,
    ⟨_, mem_ball_self (radius_pos n), patch_zero a u⟩⟩

private theorem refine_ball {Y : Type} [MetricSpace Y] {f : Y → Space A}
    {p q : Y} {n : ℕ} {r : ℝ} (hf : Function.Injective f)
    (hn : radius n < r / 2) (hp : f p ∈ f '' ball q (radius n)) :
    f '' ball q (radius n) ⊆ f '' ball p r := by
  have h : dist p q < radius n := mem_ball.mp ((hf.mem_set_image).mp hp)
  apply image_mono
  intro x hx
  rw [mem_ball] at hx ⊢
  linarith [dist_triangle_right x p q]

private theorem star_sky (p : Upper) (U : Set (Space A)) (hu : U ∈ 𝓝 (sky A p)) :
    ∃ n, ∀ z, sky A p ∈ cell n z → cell n z ⊆ U := by
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp ((isOpenEmbedding_sky A).continuous.continuousAt hu)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min (half_pos hr)
    (show 0 < (p.2 : ℝ) from p.2.property))
  refine ⟨n, fun z ↦ ?_⟩
  rcases cases_space z with ⟨q, rfl⟩ | ⟨a, u, rfl⟩
  · rw [cell_sky]
    exact fun h ↦ (refine_ball (isOpenEmbedding_sky A).injective
      (lt_min_iff.mp hn).1 h).trans (image_subset_iff.mpr hb)
  rw [cell_edge, ← patch_coords a p]
  intro h
  have hx : coords a p ∈ ball (u, ⟨0, le_rfl⟩) (radius n) :=
    ((isOpenEmbedding_patch a).injective.mem_set_image).mp h
  have hh : dist (coords a p).2 (⟨0, le_rfl⟩ : Ici (0 : ℝ)) < radius n :=
    lt_of_le_of_lt (le_max_right _ _) (mem_ball.mp hx)
  have hp : 0 < (p.2 : ℝ) := p.2.property
  have hlt : (p.2 : ℝ) < radius n := by simpa [coords, Subtype.dist_eq, abs_of_pos hp] using hh
  exact (hlt.not_ge (lt_min_iff.mp hn).2.le).elim

private theorem star_edge (a : A) (u : ℝ) (U : Set (Space A)) (hu : U ∈ 𝓝 (edge a u)) :
    ∃ n, ∀ z, edge a u ∈ cell n z → cell n z ⊆ U := by
  rw [← patch_zero a u] at hu
  obtain ⟨r, hr, hb⟩ :=
    Metric.mem_nhds_iff.mp ((isOpenEmbedding_patch a).continuous.continuousAt hu)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hr)
  refine ⟨n, fun z ↦ ?_⟩
  rcases cases_space z with ⟨p, rfl⟩ | ⟨b, v, rfl⟩
  · rw [cell_sky]
    rintro ⟨q, _, h⟩
    exact (edge_ne_sky a u q h.symm).elim
  rw [cell_edge]
  intro hx
  obtain ⟨p, hp, he⟩ := hx
  obtain ⟨rfl, rfl⟩ := patch_eq_edge he
  exact (refine_ball (isOpenEmbedding_patch b).injective hn
    (mem_image_of_mem _ hp)).trans (image_subset_iff.mpr hb)

/-- The upper metric balls and the balls at boundary points in their own charts
give a development for every selection of boundary components. -/
theorem developable (A : Set ℝ) : Develop.Developable (Space A) := by
  refine ⟨cell, cell_open, fun p U hu ↦ ?_⟩
  rcases cases_space p with ⟨x, rfl⟩ | ⟨a, u, rfl⟩
  · exact star_sky x U hu
  exact star_edge a u U hu

/-- All partially Prüferised half-planes are Moore spaces. -/
theorem moore (A : Set ℝ) : Develop.Moore (Space A) := by
  have := t2 A
  have := locallyCompact A
  exact ⟨⟨inferInstance, inferInstance⟩, developable A⟩

end TopologyByExample.Pruefer
