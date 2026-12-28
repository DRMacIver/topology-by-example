/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Collars
public import TopologyByExample.Spaces.CarpetPlane.Normalize
import Mathlib.Tactic.Linarith

/-!
# Simultaneous control for disjoint contractions

For two points in different supports, compare their final positions with one
another through the original positions in reverse order. Each part costs at most
the worst individual displacement bound for the pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

/-- The class of homeomorphisms with a dense open set of elementary germs. -/
def regularChanges : OpenApproximation.Changes P where
  accepts := Regular
  refl := Generated.refl.regular
  trans := Regular.trans

variable {ι : Type}

/-- Disjointly supported changes can be combined with at most a factor of three
in the bound on the distance between a given pair. -/
theorem simultaneous [Finite ι] (U : ι → Set P) (g : ι → P ≃ₜ P)
    (hu : ∀ i j, i ≠ j → Disjoint (U i) (U j)) (hg : ∀ i, Regular (g i))
    (hs : ∀ i, Supported (U i) (g i)) :
    ∃ k : P ≃ₜ P, Regular k ∧ (∀ i, EqOn k (g i) (U i)) ∧
      (∀ x, k x = x ∨ ∃ i, x ∈ U i ∧ k x = g i x) ∧
      ∀ x y : P, ∀ δ : ℝ, dist x y < δ / 3 →
        (∀ i, dist (g i x) (g i y) < δ / 3) → dist (k x) (k y) < δ := by
  obtain ⟨k, hk, he, h⟩ := CarpetMotions.combine_disjoint regularChanges U hu g hg hs
  refine ⟨k, hk, he, h, ?_⟩
  intro x y δ hd hv
  by_cases hxy : ∃ i, x ∈ U i ∧ y ∈ U i
  · obtain ⟨i, hx, hy⟩ := hxy
    rw [he i hx, he i hy]
    linarith [hv i, dist_nonneg (x := x) (y := y)]
  have h₁ : dist (k x) y < δ / 3 := by
    rcases h x with h' | ⟨i, hx, h'⟩
    · rwa [h']
    rw [h', ← hs i y (fun hy ↦ hxy ⟨i, hx, hy⟩)]
    exact hv i
  have h₂ : dist x (k y) < δ / 3 := by
    rcases h y with h' | ⟨i, hy, h'⟩
    · rwa [h']
    rw [h', ← hs i x (fun hx ↦ hxy ⟨i, hx, hy⟩)]
    exact hv i
  linarith [dist_triangle (k x) y (k y), dist_triangle y x (k y), dist_comm x y]

variable {D E : Square} {x y : P}

theorem radial_gap (hD : D ∈ holes) (hE : E ∈ holes) (hne : E ≠ D)
    (hr : 2 * E.r ≤ 2 * D.r) (hx : x ∈ E.disk) (hy : y ∈ E.disk) :
    D.r + dist x y ≤ dist x D.c := by
  by_cases he : x = y
  · rw [he, dist_self, add_zero]
    exact le_of_not_gt fun h ↦ disjoint_left.mp (valid.disjoint hE hD hne)
      hy (D.hole_subset h)
  by_contra! h
  have hc : x ∈ collar D (dist x y) := h
  rw [collar_eq D (dist_pos.mpr he)] at hc
  obtain ⟨t, ht, ht'⟩ := mem_thickening_iff.mp hc
  have hv := separated hE hD hne hx ht
  rw [min_eq_left hr] at hv
  exact ht'.not_ge ((E.diameter hx hy).trans hv)

end TopologyByExample.CarpetMatching
