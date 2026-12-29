/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Parametric.Lift
import TopologyByExample.Theorems.AnnularExtension.Parametric.Holes
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# The torus trick with compact parameters

The nearby lifts of a continuous family are simultaneously extended over
the periodic holes by the same choice of scales. The resulting global
homeomorphisms vary continuously in both parameter and point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real CollarFill

variable {T : Type*} [TopologicalSpace T] [T2Space T] [CompactSpace T]

private theorem fill_exterior_family {ε : ℝ} (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ h : T → OpenPartialHomeomorph E E,
      (∀ t x, x ∈ safe (13 * π / 16) → x ∈ (h t).source ∧ dist (h t x) x < η) →
      Varies h (safe (13 * π / 16)) →
      ∃ H : T → E ≃ₜ E, (Continuous fun p : T × E ↦ H p.1 p.2) ∧
        (∀ t, EqOn (H t) (h t) (safe (7 * π / 8))) ∧ ∀ t x, dist (H t x) x < ε := by
  have hp : (range centre).Pairwise fun c d ↦ 2 * (7 * π / 8) ≤ dist c d := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ hne
    exact le_trans (by linarith [pi_pos]) (centre_sep (mt (congrArg centre) hne))
  obtain ⟨η, hη, ht⟩ := fill_holes_family (T := T) (range centre) (a := 13 * π / 16)
    (by positivity) (by linarith [pi_pos]) hp hε
  refine ⟨η, hη, fun h hh hv ↦ ?_⟩
  have hs {x : E} (hx : ∀ c ∈ range centre, 13 * π / 16 < dist x c) :
      x ∈ safe (13 * π / 16) := fun n ↦ (hx _ (mem_range_self n)).le
  obtain ⟨H, hc, -, he, hb⟩ := ht h (fun t x hx ↦ hh t x (hs hx))
    (fun t x hx ↦ hv t x (hs hx))
  refine ⟨H, hc, fun t x hx ↦ he t x ?_, hb⟩
  rintro _ ⟨n, rfl⟩
  exact hx n

/-- Extend a compact family of small perturbations on a fixed ball in dimension three.
The extensions have prescribed displacement control and retain pointwise fixed lines
whenever the corresponding bounded plane sections are fixed. -/
theorem lift_family :
    ∃ R : ℝ, π < R ∧ ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ h : T → OpenPartialHomeomorph E E,
        (∀ t x, ‖x‖ < R → x ∈ (h t).source ∧ dist (h t x) x < δ) →
        Varies h (ball 0 R) →
        ∃ H : T → E ≃ₜ E, (Continuous fun p : T × E ↦ H p.1 p.2) ∧
          (∀ t x, dist (H t x) x < ε) ∧
          (∀ t x, ‖x‖ ≤ π / 8 → H t x = h t x) ∧
          ∀ t (x : E), |x 0| ≤ π / 8 → x 2 = 0 →
            (∀ y : E, ‖y‖ < R → y 0 = x 0 → h t y = y) → H t x = x := by
  obtain ⟨R, hR, ⟨F⟩⟩ := exists_immersion
  refine ⟨R, hR, fun ε hε ↦ ?_⟩
  obtain ⟨η, hη, hfill⟩ := fill_exterior_family (T := T) hε
  obtain ⟨a, ha, hi⟩ := F.injectivity
  obtain ⟨δ, hδ, _, hl⟩ := F.exists_nearby
    (lt_min ha (lt_min hη (by positivity : 0 < π / 32)))
  refine ⟨δ, hδ, fun h hh hv ↦ ?_⟩
  choose b hb hL using fun t ↦ hl (h t) (hh t)
  let L := fun t ↦ Classical.choice (hL t)
  have hb₁ t : b t < η := (lt_min_iff.mp (lt_min_iff.mp (hb t)).2).1
  have hb₂ t : b t < π / 32 := (lt_min_iff.mp (lt_min_iff.mp (hb t)).2).2
  choose u hu he using fun t ↦
    (L t).exterior (s := 25 * π / 32) (by linarith [hb₂ t])
  have hp (t : T) (x : E) (hx : x ∈ safe (13 * π / 16)) :
      x ∈ (u t).source ∧ dist (u t x) x < η := by
    rw [hu, mem_interior_iff_mem_nhds, he]
    exact ⟨safe_nhds hx (by linarith [pi_pos]), ((L t).close x (fun n ↦
      le_trans (by linarith [pi_pos]) (hx n))).trans (hb₁ t)⟩
  have hu' : Varies u (safe (13 * π / 16)) := by
    intro t x hx
    simp_rw [he]
    exact Nearby.continuous_family L hi (fun t ↦ (lt_min_iff.mp (hb t)).1)
      (fun t ↦ by linarith [pi_pos, hb₂ t]) hv t hx
  obtain ⟨H, hc, hg, hm⟩ := hfill u hp hu'
  simp_rw [he] at hg
  refine ⟨H, hc, hm, fun t x hx ↦ ?_, fun t x hx hz hfix ↦ ?_⟩
  · have hx' : x ∈ safe (3 * π / 4) := safe_central (by linarith [pi_pos])
    have hgx : ‖(L t).g x‖ ≤ π / 4 := by
      have ht := dist_triangle ((L t).g x) x 0
      simp only [dist_zero_right] at ht
      linarith [(L t).close x hx', pi_pos, hb₂ t]
    have ht := (L t).square x hx'
    rw [F.central _ hgx, F.central _ (by linarith [pi_pos] : ‖x‖ ≤ π / 4)] at ht
    exact (hg t (safe_central (by linarith))).trans ht
  · have hx' : x ∈ safe (3 * π / 4) :=
      fun n ↦ le_trans (by linarith [pi_pos]) (safe_plane hz n)
    rw [hg t (show x ∈ safe (7 * π / 8) from
      fun n ↦ le_trans (by linarith [pi_pos]) (safe_plane hz n))]
    exact (L t).fix hx' (hfix _ (F.bound x hx') (F.line x hx hz))

assert_standard_axioms lift_family

end TopologyByExample.FixedPointIndex.TorusTrick
