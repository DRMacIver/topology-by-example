/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Route
public import TopologyByExample.Theorems.FixedPointSweep.Target

/-!
# Events in an angular sweep

An encounter records the output position and the common time.
It suffices to work against the full rectangle in the target
normal plane. This leaves a free coordinate along which to shrink
the rectangle in the middle dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

/-- The target rectangle through the centre of a face. -/
def Panel.target (B : Panel m) := B.normalPlane ∩ cube m

theorem Panel.compact_target (B : Panel m) : IsCompact B.target := by
  have h : IsCompact (cube m) := by
    have he : cube m = Metric.closedBall (0 : V m) (1 / 4) := by
      ext x; simp [cube, Metric.mem_closedBall]
    rw [he]
    exact isCompact_closedBall _ _
  exact h.inter_left B.plane_closed

theorem Panel.target_flats (B : Panel m) : OnFlats (m - B.dim) B.target :=
  B.plane_flats.mono inter_subset_left

/-- A collision of the moving dual block with the target rectangle. -/
def Hit (R : Route m δ) (P : Tiling m) (A B : Panel m) (z : E m) : Prop :=
  (R.e.symm z).1 ∈ P.dual A ∧ z.1 ∈ B.target

theorem hit_iff : Hit R P A B (R.e z) ↔ z.1 ∈ P.dual A ∧ (R.e z).1 ∈ B.target := by
  simp only [Hit, Homeomorph.symm_apply_apply]

/-- The pairs on a prescribed list never meet. -/
def Avoid (R : Route m δ) (P : Tiling m) (L : Set (Panel m × Panel m)) : Prop :=
  ∀ d ∈ L, ∀ z, ¬Hit R P d.1 d.2 z

/-- Events whose sum of primal dimensions is at least k. -/
def events (R : Route m δ) (P Q : Tiling m) (k : ℕ) : Set (E m) :=
  {z | ∃ A ∈ P.faces, ∃ B ∈ Q.faces, k ≤ A.dim + B.dim ∧ Hit R P A B z}

/-- After translating, equality events are finite and higher ones absent. -/
structure Positioned (R : Route m δ) (P Q : Tiling m) : Prop where
  /-- Only finitely many events in the critical range. -/
  finite : (events R P Q (m + 1)).Finite
  /-- There are no events in the strict range. -/
  upper : ∀ z, z ∉ events R P Q (m + 2)

/-- Different event points also occur at different times. -/
structure Regular (R : Route m δ) (P Q : Tiling m) : Prop extends Positioned R P Q where
  /-- No simultaneous events at distinct positions. -/
  separate : InjOn Prod.snd (events R P Q (m + 1))

theorem Positioned.le (h : Positioned R P Q) (ha : A ∈ P.faces)
    (hb : B ∈ Q.faces) (hz : Hit R P A B z) : A.dim + B.dim ≤ m + 1 := by
  by_contra! ht
  exact h.upper z ⟨_, ha, _, hb, ht, hz⟩

end TopologyByExample.FixedPointIndex.Sweep
