/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Compactification.Transport
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Compactifying a homeomorphism with bounded displacement

A radial conjugation preserves the map where both points lie in a
prescribed core, fixes the exterior of a larger ball and increases
the displacement bound by at most a factor of two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FixedPointIndex.TorusTrick

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {r R M : ℝ}

/-- Radially compactify a bounded-displacement homeomorphism, preserving
every point whose entire outward ray is fixed and controlling displacement. -/
theorem compactify_controlled (hr : 0 < r) (hR : r < R)
    (H : V ≃ₜ V) (hH : ∀ x, dist (H x) x ≤ M) :
    ∃ G : V ≃ₜ V, (∀ x, R ≤ ‖x‖ → G x = x) ∧
      (∀ x, ‖x‖ ≤ r → ‖H x‖ ≤ r → G x = H x) ∧
      (∀ x, (∀ t : ℝ, 1 ≤ t → H (t • x) = t • x) → G x = x) ∧
      ∀ x, dist (G x) x ≤ 2 * M := by
  let s : Compactifier := ⟨r, R, hr, hR⟩
  have hi (x : V) : dist (H.symm x) x ≤ M := by
    simpa only [H.apply_symm_apply, dist_comm x] using hH (H.symm x)
  let G : V ≃ₜ V :=
    ⟨⟨s.transport H, s.transport H.symm, s.transport_left H, s.transport_left H.symm⟩,
      s.continuous_transport H hH, s.continuous_transport H.symm hi⟩
  exact ⟨G, fun _ hx ↦ s.transport_outer H hx, fun _ hx hy ↦ s.transport_core H hx hy,
    fun _ hx ↦ s.transport_ray H hx, s.transport_dist H hH⟩

/-- Compactify a bounded-displacement homeomorphism without changing its
action where both a point and its image lie in the prescribed core. -/
theorem compactify (hr : 0 < r) (hR : r < R) (H : V ≃ₜ V) (hH : ∀ x, dist (H x) x ≤ M) :
    ∃ G : V ≃ₜ V, (∀ x, R ≤ ‖x‖ → G x = x) ∧
      (∀ x, ‖x‖ ≤ r → ‖H x‖ ≤ r → G x = H x) ∧
      ∀ x, (∀ t : ℝ, 1 ≤ t → H (t • x) = t • x) → G x = x := by
  obtain ⟨G, hf, he, hg, _⟩ := compactify_controlled hr hR H hH
  exact ⟨G, hf, he, hg⟩

/-- Uniformly small homeomorphisms admit uniformly small compactifications. -/
theorem compactify_small (hr : 0 < r) (hR : r < R) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ H : V ≃ₜ V, (∀ x, dist (H x) x < δ) →
      ∃ G : V ≃ₜ V, (∀ x, R ≤ ‖x‖ → G x = x) ∧
        (∀ x, ‖x‖ ≤ r → ‖H x‖ ≤ r → G x = H x) ∧
        (∀ x, (∀ t : ℝ, 1 ≤ t → H (t • x) = t • x) → G x = x) ∧
        ∀ x, dist (G x) x < ε := by
  refine ⟨ε / 3, by linarith, fun H hH ↦ ?_⟩
  obtain ⟨G, hf, he, hg, hb⟩ := compactify_controlled hr hR H (fun x ↦ (hH x).le)
  exact ⟨G, hf, he, hg, fun x ↦ (hb x).trans_lt (by linarith)⟩

assert_standard_axioms compactify_controlled
assert_standard_axioms compactify
assert_standard_axioms compactify_small

end TopologyByExample.FixedPointIndex.TorusTrick
