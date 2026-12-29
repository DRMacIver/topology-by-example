/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRelocate
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.Linarith

/-!
# Placing finitely many points inside a square

Assign a real number to each point of a finite set in an open
square. A homeomorphism fixed off the square can move each point
so its first coordinate avoids an interval about its assigned value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

local notation "D" => (Fin 2 → ℝ)
variable {p : D} {r : ℝ} {S : Set D}

private theorem square_target (p : D) (hr : 0 < r) (hf : S.Finite) (b : ℝ) :
    ∃ y ∈ ball p r, y ∉ S ∧ r / 2 < |y 0 - b| := by
  let T := (fun z : D ↦ z 0 - p 0) '' S
  have ht : T.Finite := hf.image _
  have h : ∃ t : ℝ, t ∉ T ∧ |t| < r ∧ r / 2 < |p 0 + t - b| := by
    rcases le_total b (p 0) with hb | hb
    · obtain ⟨t, ⟨h₁, h₂⟩, h₃⟩ := not_subset_iff_exists_mem_notMem.mp
        (show ¬Ioo (r / 2) r ⊆ T from fun h ↦ Ioo_infinite (half_lt_self hr) (ht.subset h))
      exact ⟨t, h₃, abs_lt.mpr ⟨by linarith, h₂⟩,
        (show r / 2 < p 0 + t - b by linarith).trans_le (le_abs_self _)⟩
    · obtain ⟨t, ⟨h₁, h₂⟩, h₃⟩ := not_subset_iff_exists_mem_notMem.mp
        (show ¬Ioo (-r) (-(r / 2)) ⊆ T from
          fun h ↦ Ioo_infinite (neg_lt_neg (half_lt_self hr)) (ht.subset h))
      exact ⟨t, h₃, abs_lt.mpr ⟨h₁, by linarith⟩,
        (show r / 2 < -(p 0 + t - b) by linarith).trans_le (neg_le_abs _)⟩
  obtain ⟨t, h₁, h₂, h₃⟩ := h
  refine ⟨fun i ↦ p i + t, ?_, fun h ↦ h₁ ⟨_, h, add_sub_cancel_left _ _⟩, h₃⟩
  rw [mem_ball, dist_pi_lt_iff hr]
  exact fun i ↦ by simpa [Real.dist_eq] using h₂

private theorem square_chart (p : D) (hr : 0 < r) :
    ∃ e : D → D, IsOpenEmbedding e ∧ range e = ball p r := by
  let e : OpenPartialHomeomorph D D := OpenPartialHomeomorph.univBall p r
  have he : e.source = univ := OpenPartialHomeomorph.univBall_source _ _
  refine ⟨e, e.isOpenEmbedding he, ?_⟩
  rw [← image_univ, ← he, e.image_source_eq_target]
  exact OpenPartialHomeomorph.univBall_target p hr

/-- Move finitely many points in a square off prescribed bands of
width equal to half the side length. -/
theorem place_in_square (hr : 0 < r) (hf : S.Finite) (hs : S ⊆ ball p r) (b : D → ℝ) :
    ∃ φ : D ≃ₜ D, (∀ x, x ∉ ball p r → φ x = x) ∧
      ∀ x ∈ S, r / 2 < |φ x 0 - b x| := by
  obtain ⟨e, he, heq⟩ := square_chart p hr
  induction S, hf using Set.Finite.induction_on with
  | empty => exact ⟨.refl D, fun _ _ ↦ rfl, fun _ h ↦ h.elim⟩
  | @insert x S hx hf ih =>
    obtain ⟨φ, hφ, hmove⟩ := ih ((subset_insert _ _).trans hs)
    obtain ⟨y, hy, hyn, hy'⟩ := square_target p hr (hf.image φ) (b x)
    have hx' : φ x ∈ ball p r := by
      by_contra h
      exact h ((φ.injective (hφ _ h)).symm ▸ hs (mem_insert _ _))
    have hn : φ x ∉ φ '' S := fun h ↦ hx (φ.injective.mem_set_image.mp h)
    obtain ⟨ψ, hψ, hψ'⟩ := move_in_chart_off_finite (by decide) he (hf.image φ)
      ⟨heq.ge hx', hn⟩ ⟨heq.ge hy, hyn⟩
    refine ⟨φ.trans ψ, fun z hz ↦ ?_, ?_⟩
    · exact (congrArg ψ (hφ z hz)).trans (hψ' _ (fun h ↦ hz (heq.le h.1)))
    rintro z hz
    change r / 2 < |ψ (φ z) 0 - b z|
    rcases hz with rfl | hz
    · rwa [hψ]
    rw [hψ' _ (fun h ↦ h.2 (mem_image_of_mem _ hz))]
    exact hmove z hz

end TopologyByExample.FixedPointIndex
