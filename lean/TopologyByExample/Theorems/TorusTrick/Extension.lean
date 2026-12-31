/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Exterior
import TopologyByExample.Theorems.AnnularExtension.Holes
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A small global extension fixing prescribed parallel lines

The lift and the given map agree on a smaller central patch. A line
can be fixed all the way to infinity by requiring the original map to
fix the image of that line, which stays in one bounded plane section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real

private theorem fill_exterior {ε : ℝ} (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ h : OpenPartialHomeomorph E E,
      (∀ x ∈ safe (13 * π / 16), x ∈ h.source ∧ dist (h x) x < η) →
      ∃ H : E ≃ₜ E, EqOn H h (safe (7 * π / 8)) ∧ ∀ x, dist (H x) x < ε := by
  have hp : (range centre).Pairwise fun c d ↦ 2 * (7 * π / 8) ≤ dist c d := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ hne
    exact le_trans (by linarith [pi_pos]) (centre_sep (mt (congrArg centre) hne))
  obtain ⟨η, hη, ht⟩ := fill_holes (range centre) (a := 13 * π / 16)
    (by positivity) (by linarith [pi_pos]) hp hε
  refine ⟨η, hη, fun h hh ↦ ?_⟩
  obtain ⟨H, _, he, hb⟩ := ht h fun x hx ↦ hh x fun n ↦ (hx _ (mem_range_self n)).le
  refine ⟨H, fun x hx ↦ he x ?_, hb⟩
  rintro _ ⟨n, rfl⟩
  exact hx n

/-- Extend small perturbations of the identity from a fixed central ball.
Each line parallel to the second axis in the middle plane remains
pointwise fixed if the corresponding transverse section is fixed. -/
theorem lift_lines :
    ∃ R : ℝ, π < R ∧ ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ h : OpenPartialHomeomorph E E,
        (∀ x : E, ‖x‖ < R → x ∈ h.source ∧ dist (h x) x < δ) →
        ∃ H : E ≃ₜ E, (∀ x, dist (H x) x < ε) ∧
          (∀ x : E, ‖x‖ ≤ π / 8 → H x = h x) ∧
          ∀ x : E, |x 0| ≤ π / 8 → x 2 = 0 →
            (∀ y : E, ‖y‖ < R → y 0 = x 0 → h y = y) → H x = x := by
  obtain ⟨R, hR, ⟨F⟩⟩ := exists_immersion
  refine ⟨R, hR, fun ε hε ↦ ?_⟩
  obtain ⟨η, hη, hfill⟩ := fill_exterior hε
  obtain ⟨δ, hδ, _, hl⟩ := F.exists_nearby (lt_min hη (by positivity : 0 < π / 32))
  refine ⟨δ, hδ, fun h hh ↦ ?_⟩
  obtain ⟨b, hb, ⟨L⟩⟩ := hl h hh
  obtain ⟨hb₁, hb₂⟩ := lt_min_iff.mp hb
  obtain ⟨u, hu, he⟩ := L.exterior (s := 25 * π / 32) (by linarith)
  have hp (x : E) (hx : x ∈ safe (13 * π / 16)) : x ∈ u.source ∧ dist (u x) x < η := by
    rw [hu, mem_interior_iff_mem_nhds, he]
    exact ⟨safe_nhds hx (by linarith [pi_pos]), (L.close x (fun n ↦
      le_trans (by linarith [pi_pos]) (hx n))).trans hb₁⟩
  obtain ⟨H, hg, hm⟩ := hfill u hp
  rw [he] at hg
  refine ⟨H, hm, fun x hx ↦ ?_, fun x hx hz hi ↦ ?_⟩
  · have hx' : x ∈ safe (3 * π / 4) := safe_central (by linarith [pi_pos])
    have hgx : ‖L.g x‖ ≤ π / 4 := by
      have ht := dist_triangle (L.g x) x 0
      simp only [dist_zero_right] at ht
      linarith [L.close x hx', pi_pos]
    have ht := L.square x hx'
    rw [F.central _ hgx, F.central _ (by linarith [pi_pos] : ‖x‖ ≤ π / 4)] at ht
    exact (hg (safe_central (by linarith))).trans ht
  · have hx' : x ∈ safe (3 * π / 4) :=
      fun n ↦ le_trans (by linarith [pi_pos]) (safe_plane hz n)
    rw [hg (show x ∈ safe (7 * π / 8) from
      fun n ↦ le_trans (by linarith [pi_pos]) (safe_plane hz n))]
    exact L.fix hx' (hi _ (F.bound x hx') (F.line x hx hz))

assert_standard_axioms lift_lines

end TopologyByExample.FixedPointIndex.TorusTrick
