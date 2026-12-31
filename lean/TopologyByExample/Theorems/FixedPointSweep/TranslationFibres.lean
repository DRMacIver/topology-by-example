/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Event
public import TopologyByExample.Theorems.FixedPointSweep.Translate

/-!
# Translation parameters for angular events

A displacement is the difference between a target point and
the spatial component of a moving point. The set of pairs has
dimension at most m in the critical range and strictly less for
higher sums of the primal dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Module Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

/-- Two dual points, the first already moving and carrying its time label. -/
def pairs (R : Route m δ) (P Q : Tiling m) (k : ℕ) : Set (E m × V m) :=
  ⋃ A ∈ P.faces, ⋃ B ∈ {B ∈ Q.faces | k ≤ A.dim + B.dim},
    (R.e '' (P.dual A ×ˢ univ)) ×ˢ B.target

theorem pairs_flats (R : Route m δ) (P Q : Tiling m) {k d : ℕ} (h : 2 * m + 1 ≤ d + k) :
    OnFlats d (pairs R P Q k) := by
  apply OnFlats.biUnion P.finite
  intro A _
  refine OnFlats.biUnion (Q.finite.sep _) ?_
  intro B hb
  have hu : OnFlats 1 (univ : Set ℝ) := by simpa using flats_all (univ : Set ℝ)
  have he := (R.rules.restrict _).image (flats_prod (P.dual_flats A) hu)
  apply (flats_prod he B.target_flats).mono_dim
  have := A.dim_le
  have := B.dim_le
  have := hb.2
  omega

/-- Translation required for a pair to collide. -/
def offset (m : ℕ) : E m × V m →ₗ[ℝ] V m :=
  LinearMap.snd _ _ _ - (LinearMap.fst _ _ _).comp (LinearMap.fst _ _ _)

theorem translation_fibres (R : Route m δ) (P Q : Tiling m) (hm : 0 < m) :
    ∃ U : Set (V m), Dense U ∧
      ∀ v ∈ U, {p ∈ pairs R P Q (m + 1) | offset m p = v}.Finite ∧
        v ∉ offset m '' pairs R P Q (m + 2) := by
  have hd : finrank ℝ (V m) = m := by simp [V]
  obtain ⟨U, ho, hu, h⟩ := projection_finite
    (pairs_flats R P Q (k := m + 1) (d := m) (by omega)) (offset m) hd.ge
  have ht := (pairs_flats R P Q (k := m + 2) (d := m - 1) (by omega)).linear_image (offset m)
  have hv := ht.dense_compl (by omega)
  exact ⟨_, hu.inter_of_isOpen_left hv ho, fun v h' ↦ ⟨h v h'.1, h'.2⟩⟩

end TopologyByExample.FixedPointIndex.Sweep
