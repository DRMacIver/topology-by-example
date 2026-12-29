/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Dense
public import TopologyByExample.Theorems.FixedPointSweep.Rules
import Mathlib.LinearAlgebra.Pi
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The planar remainder in ordinary three-space

Separate the two coordinate changes. In the target only the last
coordinate matters. In the source an affine change puts an arbitrary
horizontal segment on the first axis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

open Cancellation

/-- Displacement of a compact subset of a coordinate line from a
topological image of a compact, relatively nowhere dense plane set
by a small homeomorphism given by finitely many affine formulas. -/
def DustAvoidance : Prop :=
  ∀ (J : V 3 ≃ₜ V 3) {D K O : Set (V 3)} {ε : ℝ}, IsCompact D →
    (∀ x ∈ D, x 2 = 0) →
    (∀ x ∈ D, ∀ r > 0, ∃ y ∉ D, y 2 = 0 ∧ dist y x < r) →
    IsCompact K → (∀ x ∈ K, x 1 = 0 ∧ x 2 = 0) → IsOpen O → K ⊆ O → 0 < ε →
    ∃ g : V 3 ≃ₜ V 3, (∃ L, IsCompact L ∧ L ⊆ O ∧ ∀ x ∉ L, g x = x) ∧
      (∀ x, dist (g x) x < ε) ∧
      (∃ A : Set ((V 3 →L[ℝ] V 3) × V 3), A.Finite ∧ ∀ x, ∃ p ∈ A, g x = p.1 x + p.2) ∧
      Disjoint (g '' K) (J '' D)

/-- Read the last coordinate as height. -/
def planeFrame : V 3 ≃L[ℝ] E 2 :=
  ((LinearEquiv.piCongrLeft' ℝ (fun _ : Fin 3 ↦ ℝ) (Equiv.swap 0 2)).trans
    (heightEquiv 2).toLinearEquiv).toContinuousLinearEquiv

theorem planeFrame_height (x : V 3) : (planeFrame x).2 = x 2 := by
  change x ((Equiv.swap (0 : Fin 3) 2).symm 0) = x 2
  simp

variable {D : Set (E 2)}

theorem Sparse.coordinates (h : Sparse D) :
    IsCompact (planeFrame.symm '' D) ∧ (∀ x ∈ planeFrame.symm '' D, x 2 = 0) ∧
      ∀ x ∈ planeFrame.symm '' D, ∀ r > 0, ∃ y ∉ planeFrame.symm '' D,
        y 2 = 0 ∧ dist y x < r := by
  have he (x : E 2) : planeFrame.symm x 2 = x.2 := by
    rw [← planeFrame_height (planeFrame.symm x), planeFrame.apply_symm_apply]
  refine ⟨h.compact.image planeFrame.symm.continuous, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact (he x).trans (h.plane x hx)
  rintro _ ⟨x, hx, rfl⟩ r hr
  obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.mp planeFrame.symm.continuous.continuousAt r hr
  obtain ⟨y, hy, hz, hy'⟩ := h.gaps x hx δ hδ
  exact ⟨_, fun hm ↦ hy (planeFrame.symm.injective.mem_set_image.mp hm),
    (he y).trans hz, hd hy'⟩

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
