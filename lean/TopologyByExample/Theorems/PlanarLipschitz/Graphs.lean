/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Walks
import Mathlib.Tactic.Linarith

/-!
# A fixed point criterion using walks in intersection graphs

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- Short walks between the images of samples in overlapping cells
are sufficient. The number of steps may grow as the mesh tends to zero. -/
theorem fixed_of_short_walks (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (h : ∀ R > 0, ∃ (t : ℝ) (N : ℕ) (ι : Type) (U : ι → Set ℂ) (s : ι → ℂ),
      0 < t ∧ (N + 1 : ℝ) * t ≤ R ∧ K ⊆ ⋃ i, U i ∧
      (∀ i, IsOpen (U i) ∧ IsPreconnected (U i) ∧ s i ∈ K ∩ U i) ∧
      (∀ i, ∀ x ∈ U i, ∀ y ∈ U i, dist x y < t) ∧
      ∀ i j, (U i ∩ U j).Nonempty → ∃ n ≤ N, ∃ v : ℕ → ι,
        f (s i) ∈ U (v 0) ∧ f (s j) ∈ U (v n) ∧
          ∀ k < n, (U (v k) ∩ U (v (k + 1))).Nonempty) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  obtain ⟨t, N, ι, U, s, ht, ht', hcov, hs, hd, hwalk⟩ := h D.R D.radius_pos
  have hr : t ≤ D.R := by linarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) N) ht.le]
  obtain ⟨i, j, hij, hlong⟩ := D.walk_obstruction (d := fun _ ↦ t)
    hcov (fun i ↦ (hs i).1) (fun i ↦ (hs i).2.1) hd (fun _ ↦ hr) s (fun i ↦ (hs i).2.2)
  obtain ⟨n, hn', v, hp, hq, hw⟩ := hwalk i j hij
  have hle : (n : ℝ) ≤ N := by exact_mod_cast hn'
  have hgt := hlong n v hp hq hw
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at hgt
  linarith [mul_le_mul_of_nonneg_right hle ht.le, D.radius_small, D.pos]

end TopologyByExample.PlanarLipschitz
