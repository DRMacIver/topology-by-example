/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Motion
public import TopologyByExample.Theorems.PlaneContacts.Dimension
public import TopologyByExample.Theorems.FiniteTracks.Stationary
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Stationary isolated affine fixed points in dimension three

Take the cylinder sweep smaller than a Lebesgue number for a
cover by charts. This puts each track in a chart, so the loops
at the fixed points can be straightened without changing the
final homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Sweep

variable {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

/-- Arbitrarily close to the identity there is a homeomorphism with
finitely many fixed points in a common affine chart, isotopic to the
identity relative to the entire fixed set. -/
theorem stationary_affine (hc : ∀ x : X, ∃ e : V 3 → X, IsOpenEmbedding e ∧ e 0 = x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (J : Isotopy X) (e : E 2 → X) (S : Set (E 2)),
      FiniteAffine (J.map 1) e S ∧ (∀ t x, x ∈ e '' S → J.map t x = x) ∧
        ∀ x, dist (J.map 1 x) x < ε := by
  obtain ⟨F, e, S, hf, ht, hsmall⟩ :=
    LocalIsolation.small_tracks (sweep_of_two le_rfl) hc hε
  obtain ⟨J, hj, hs⟩ := F.stationary_finite (hf.finite.image e)
    (fun x hx ↦ (hf.fixed x).mpr hx) (fun x _ ↦ ht x)
  refine ⟨J, e, S, ?_, hs, fun x ↦ ?_⟩
  · rwa [hj]
  rw [hj]
  exact hsmall 1 x

assert_standard_axioms stationary_affine

end TopologyByExample.FixedPointIndex.Cancellation.Three
