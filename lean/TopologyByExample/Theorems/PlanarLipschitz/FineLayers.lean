/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.FineTests
public import TopologyByExample.Theorems.PlanarLipschitz.Layers
import Mathlib.Tactic.Linarith

/-!
# Disjoint discs from tests at closely spaced radii

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {C : Carrier K} {δ a : ℝ} {r : ℕ → ℝ} {j : ℕ}
  {p : ℕ → ℂ} {g : ℕ → ℂ → ℝ}

/-- The part of the exterior collar between distances δ and 3δ.
These regions are disjoint for scales decreasing by a factor of three. -/
def shell (K : Set ℂ) (δ : ℝ) := thickening (3 * δ) K \ thickening δ K

theorem shell_subset (hδ : 0 < δ) : shell K δ ⊆ collar K δ :=
  fun _ hz ↦ ⟨hz.1, fun h ↦ hz.2 (self_subset_thickening hδ K h)⟩

/-- Avoiding the earlier centres allows the short-segment test on
each later exterior, even when consecutive radii have ratio close to
one. The subsequent signs persist along the arc and the disc. -/
theorem fine_disc (hδ : 0 < δ) (ha : δ ≤ a) (hm : Monotone r)
    (hr : 2 * δ ≤ r j) (hu : r j ≤ 1)
    (hb : ∀ i ≤ j, FineTest C δ a (r i) (r (i + 1)) (p i) (g i))
    {ρ : ℝ} (hρ : ρ ∈ Icc (2 * a) (3 * a) \ excluded p (fun _ ↦ 8 * δ) j) :
    ∃ v ∈ sphere (p j) ρ, ball v δ ⊆ layer (shell K δ) g j := by
  have hj := hb _ le_rfl
  obtain ⟨w, hw, he, hp⟩ := hj.radial _ hρ.1
  have hd : 2 * δ ≤ infDist w K :=
    hr.trans (le_of_not_gt fun h ↦ C.sub he
      ((mem_thickening_iff_infDist_lt C.conn.nonempty).mpr h))
  have hneg (i) (hi : i < j) : g i w < 0 := by
    refine (hb i hi.le).later _ (hm hi) hu _ he ?_
    exact avoids_previous (δ := δ) hi hρ.2 (by linarith) hw (by rwa [dist_self])
  obtain ⟨v, hv, hv', T, ht, hw', hsub, hfar⟩ := circle_to_collar
    C.conn.nonempty hδ (by linarith [hρ.1.1]) hw hd (hj.contact _ hρ.1)
  refine ⟨v, hv, fun z hz ↦ layer_of_signs (t := r) ha (fun _ _ ↦ by linarith)
    (fun i hi ↦ (hb _ hi).toBarrier) hρ hneg hp ht hw' hfar (hsub hz) ⟨(hv' hz).1, ?_⟩⟩
  exact fun h ↦ (hfar z (hsub hz)).1.not_gt ((mem_thickening_iff_infDist_lt
    C.conn.nonempty).mp h)

end TopologyByExample.PlanarLipschitz
