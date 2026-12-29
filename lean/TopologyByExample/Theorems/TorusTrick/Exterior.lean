/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Lift
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extension to a neighbourhood of a closed exterior

Separate the domain on which the lift is selected from the closed set
on which an open embedding is needed. The margin is used to stay
inside the charts, even near a hole.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Filter

variable {r R b s : ℝ} {F : Immersion r R} {h : OpenPartialHomeomorph E E}

theorem Nearby.exterior (L : Nearby F h b) (hs : r + b < s) :
    ∃ u : OpenPartialHomeomorph E E, u.source = interior (safe s) ∧ (u : E → E) = L.g := by
  let U := interior (safe s)
  have ho : IsOpen U := isOpen_interior
  have hsub : U ⊆ safe r := by
    intro x hx n
    have hy : x ∈ safe s := interior_subset hx
    linarith [hy n, L.pos]
  have hl : IsLocalHomeomorphOn L.g U :=
    fun _ hx ↦ L.localAt hs (interior_subset hx)
  have hm : IsOpenMap (U.domRestrict L.g) := by
    apply isOpenMap_iff_nhds_le.mpr
    intro x
    change 𝓝 (L.g x.val) ≤ map (L.g ∘ Subtype.val) (𝓝 x)
    rw [← map_map, ho.isOpenEmbedding_subtypeVal.map_nhds_eq]
    obtain ⟨e, he, h⟩ := hl x x.property
    rw [h, e.map_nhds_eq he]
  let p := (L.inj.mono hsub).toPartialEquiv L.g U
  exact ⟨OpenPartialHomeomorph.ofContinuousOpenRestrict p hl.continuousOn hm ho, rfl, rfl⟩

theorem Immersion.exists_nearby (F : Immersion r R) {η : ℝ} (hη : 0 < η) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ η ∧ ∀ h : OpenPartialHomeomorph E E,
      (∀ x : E, ‖x‖ < R → x ∈ h.source ∧ dist (h x) x < δ) →
      ∃ b : ℝ, b < η ∧ Nonempty (Nearby F h b) := by
  obtain ⟨a, ha, h₁⟩ := F.injectivity
  let b := min (a / 3) (η / 2)
  have hb : 0 < b := lt_min (by positivity) (half_pos hη)
  obtain ⟨d, hd, h₂⟩ := F.covering hb
  refine ⟨min d b, lt_min hd hb,
    (min_le_right _ _).trans ((min_le_right _ _).trans (half_le_self hη.le)), ?_⟩
  intro h hh
  have hc (x : E) : ∃ y : E, x ∈ safe r → dist y x < b ∧ F.f y = h (F.f x) := by
    by_cases hx : x ∈ safe r
    · obtain ⟨y, hy, he⟩ := h₂ x hx (mem_ball.mpr
        ((hh _ (F.bound _ hx)).2.trans_le (min_le_left _ _)))
      exact ⟨y, fun _ ↦ ⟨hy, he⟩⟩
    · exact ⟨x, fun h' ↦ (hx h').elim⟩
  choose g hg using hc
  refine ⟨b, (min_le_right _ _).trans_lt (half_lt_self hη),
    ⟨⟨g, hb, fun _ hx ↦ (hh _ (F.bound _ hx)).1, fun x hx ↦ ?_,
      fun x hx ↦ (hg x hx).1, fun x hx ↦ (hg x hx).2⟩⟩⟩
  exact (h₁ x hx).mono (ball_subset_ball (by dsimp [b]; linarith [min_le_left (a / 3) (η / 2)]))

end TopologyByExample.FixedPointIndex.TorusTrick
