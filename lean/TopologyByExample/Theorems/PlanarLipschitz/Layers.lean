/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Barrier
public import TopologyByExample.Theorems.PlanarLipschitz.Circles
import Mathlib.Tactic.Linarith

/-!
# Separate regions of the collar for successive scales

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {C : Carrier K} {δ a : ℝ} {r : ℕ → ℝ}
  {p : ℕ → ℂ} {g : ℕ → ℂ → ℝ} {j : ℕ}

/-- Select the first positive test. -/
def layer (S : Set ℂ) (g : ℕ → ℂ → ℝ) (j : ℕ) : Set ℂ :=
  S ∩ {z | 0 < g j z} ∩ ⋂ i < j, {z | g i z < 0}

theorem layer_subset {S : Set ℂ} : layer S g j ⊆ S := fun _ hz ↦ hz.1.1

theorem layer_disjoint (S : Set ℂ) (g : ℕ → ℂ → ℝ) {i j : ℕ}
    (h : i < j) : Disjoint (layer S g i) (layer S g j) := by
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  exact (show 0 < g i z from hz.1.2).not_ge (show g i z < 0 from
    mem_iInter₂.mp hz'.2 i h).le

theorem layer_eq (S : Set ℂ) (g : ℕ → ℂ → ℝ) (j : ℕ) :
    layer S g j = S ∩ layer univ g j := by
  simp only [layer, univ_inter, inter_assoc]

theorem layer_open (hg : ∀ i ≤ j, Continuous (g i)) :
    IsOpen (layer univ g j) :=
  (isOpen_univ.inter (isOpen_lt continuous_const (hg _ le_rfl))).inter
      ((finite_lt_nat j).isOpen_biInter fun _ hi ↦
        isOpen_lt (hg _ (Nat.le_of_lt hi)) continuous_const)

/-- Omit a short interval about the distance to each earlier centre. -/
def excluded (p : ℕ → ℂ) (r : ℕ → ℝ) (j : ℕ) : Set ℝ :=
  ⋃ i ∈ Finset.range j, ball (dist (p i) (p j)) (2 * r (i + 1))

theorem avoids_previous {ρ : ℝ} {i : ℕ} (hi : i < j)
    (he : ρ ∉ excluded p r j) (hd : δ ≤ r (i + 1))
    {z y : ℂ} (hy : y ∈ sphere (p j) ρ) (hz : dist z y < δ) :
    r (i + 1) ≤ dist z (p i) := by
  have h : 2 * r (i + 1) ≤ dist ρ (dist (p i) (p j)) :=
    le_of_not_gt fun h ↦ he (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hi, mem_ball.mpr h⟩)
  rw [← mem_sphere.mp hy, Real.dist_eq] at h
  have h' := h.trans (abs_dist_sub_le y (p i) (p j))
  linarith [dist_triangle_left y (p i) z]

/-- Once the signs at the starting point are known, the radius of
each exterior may be different from the separation bound for its test. -/
theorem layer_of_signs {t : ℕ → ℝ} (ha : δ ≤ a)
    (hr : ∀ i < j, δ ≤ r (i + 1))
    (hb : ∀ i ≤ j, Barrier C δ a (t i) (r (i + 1)) (p i) (g i))
    {ρ : ℝ} (hρ : ρ ∈ Icc (2 * a) (3 * a) \ excluded p r j)
    {w z : ℂ} (hne : ∀ i < j, g i w < 0) (hp : 0 < g j w)
    {T S : Set ℂ} (ht : IsPreconnected T) (hw' : w ∈ T)
    (hfar : ∀ u ∈ T, δ ≤ infDist u K ∧ ∃ y ∈ sphere (p j) ρ, dist u y < δ)
    (hz : z ∈ T) (hs : z ∈ S) : z ∈ layer S g j := by
  have hj := hb _ le_rfl
  refine ⟨⟨hs, ?_⟩, mem_iInter₂.mpr ?_⟩
  · refine keep_positive ht hj.cont ?_ hw' hz hp
    intro u hu
    obtain ⟨h₁, y, hy, h₂⟩ := hfar _ hu
    exact hj.nonzero u h₁ ((min_le_left _ _).trans (by
      linarith [mem_sphere.mp hy, hρ.1.1, dist_triangle_left y (p j) u]))
  · intro i hi
    have hb' := hb _ (Nat.le_of_lt hi)
    apply neg_pos.mp
    refine keep_positive (g := fun z ↦ -g i z) ht hb'.cont.neg ?_ hw'
      hz (neg_pos.mpr (hne _ hi))
    intro u hu
    obtain ⟨h₁, y, hy, h₂⟩ := hfar _ hu
    exact neg_ne_zero.mpr (hb'.nonzero _ h₁ ((min_le_right _ _).trans
      (avoids_previous hi hρ.2 (hr _ hi) hy h₂)))

/-- A connected move from a witness, staying in the prescribed annulus
and away from the continuum, preserves its first positive test. -/
theorem layer_mem (hδ : 0 < δ) (ha : δ ≤ a)
    (hm : Monotone r) (h₀ : 2 * δ ≤ r 0) (hu : r j ≤ 1)
    (hb : ∀ i ≤ j, Barrier C δ a (r i) (r (i + 1)) (p i) (g i))
    {ρ : ℝ} (hρ : ρ ∈ Icc (2 * a) (3 * a) \ excluded p r j)
    {w z : ℂ} (he : w ∈ C.exterior (thickening (r j) K)) (hp : 0 < g j w)
    {T S : Set ℂ} (ht : IsPreconnected T) (hw' : w ∈ T)
    (hfar : ∀ u ∈ T, δ ≤ infDist u K ∧ ∃ y ∈ sphere (p j) ρ, dist u y < δ)
    (hz : z ∈ T) (hs : z ∈ S) : z ∈ layer S g j := by
  refine layer_of_signs ha (fun i _ ↦ by linarith [hm (Nat.zero_le (i + 1))])
    hb hρ ?_ hp ht hw' hfar hz hs
  intro i hi
  exact (hb i hi.le).negative _ (hm hi) hu _ he

/-- Every nonexcluded radius supports a full disc of the chosen radius
in this layer. The earlier tests stay negative during the entire move. -/
theorem layer_disc (hδ : 0 < δ) (ha : δ ≤ a)
    (hm : Monotone r) (h₀ : 2 * δ ≤ r 0) (hu : r j ≤ 1)
    (hb : ∀ i ≤ j, Barrier C δ a (r i) (r (i + 1)) (p i) (g i))
    {ρ : ℝ} (hρ : ρ ∈ Icc (2 * a) (3 * a) \ excluded p r j) :
    ∃ v ∈ sphere (p j) ρ, ball v δ ⊆ layer (collar K δ) g j := by
  have hj := hb _ le_rfl
  obtain ⟨w, hw, he, hp⟩ := hj.radial _ hρ.1
  have hd : 2 * δ ≤ infDist w K :=
    (h₀.trans (hm (Nat.zero_le j))).trans (le_of_not_gt fun h ↦ C.sub he
      ((mem_thickening_iff_infDist_lt C.conn.nonempty).mpr h))
  obtain ⟨v, hv, hv', T, ht, hw', hsub, hfar⟩ := circle_to_collar
    C.conn.nonempty hδ (by linarith [hρ.1.1]) hw hd (hj.contact _ hρ.1)
  exact ⟨v, hv, fun _ hz ↦ layer_mem hδ ha hm h₀ hu hb hρ he hp ht hw' hfar
    (hsub hz) (hv' hz)⟩

end TopologyByExample.PlanarLipschitz
