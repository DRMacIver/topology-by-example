/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Extremes
public import TopologyByExample.Theorems.FixedPointCancellation.Descent
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Preparing a pair of angular grids

The only general position input is separation of compacta supported
on finitely many flats in complementary skeletons. The final stage
uses the direct affine construction on edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

open Cancellation

/-- Prepare source and target by arbitrarily small changes, assuming
disjunction for the flat skeletons in the ambient cylinder coordinates. -/
theorem prepare_of_motion (hm : 2 ≤ m) (he : EdgePosition m)
    (hw : ∀ {k l : ℕ}, k + l < m + 1 → ∀ (A B : Set (E m)), IsCompact A → IsCompact B →
      OnFlats k A → OnFlats l B → ∀ (H : E m ≃ₜ E m) (W : Set (E m)), IsOpen W →
        H '' A ∩ B ⊆ W → ∀ a : ℝ, 0 < a →
          ∃ L : E m ≃ₜ E m, (∀ x ∉ W, L x = x) ∧ (∀ y, dist (L y) y < a) ∧
            Disjoint (L '' (H '' A)) B)
    {𝒢 : Set (Grid m)} (g : 𝒢.Nonempty) (r : Refinable 𝒢) (Q : Grid m)
    (H : E m ≃ₜ E m) (hH : ∃ K : Set (E m), IsCompact K ∧ ∀ x ∉ K, H x = x)
    {O : Set (E m)} (ho : IsOpen O) (hO : ∀ x : V m, ‖x‖ ≤ 1 / 4 → (x, (0 : ℝ)) ∈ O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P ∈ 𝒢, ∃ L : E m ≃ₜ E m, (∀ x ∉ O, L x = x) ∧ (∀ y, dist (L y) y < ε) ∧
      P.Prepared Q (H.trans L) := by
  have hb := (base m).continuous_of_finiteDimensional
  have move (P : Grid m) (k : ℕ) (hk : k ≤ m) (H' : E m ≃ₜ E m) (a : ℝ) (ha : 0 < a) :
      ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < a) ∧
        Disjoint ((H'.trans L) '' (base m '' P.skeleton k))
          (base m '' Q.skeleton (m - k)) := by
    have ht := (Q.compact_skeleton (m - k)).image hb
    have hsub : base m '' Q.skeleton (m - k) ⊆ O := by
      rintro _ ⟨x, hx, rfl⟩
      exact hO x (bound_skeleton hx)
    obtain ⟨U, hu, hu', hu''⟩ := compact_buffer ht ho hsub
    obtain ⟨L, hl, hd, he⟩ := hw (k := k) (l := m - k) (by omega) _ _
      ((P.compact_skeleton k).image hb) ht ((P.flats_skeleton k).linear_image (base m))
      ((Q.flats_skeleton (m - k)).linear_image (base m)) H' U hu
      (inter_subset_right.trans hu') a ha
    rw [image_image] at he
    exact ⟨L, hu'' L hl, hd, he⟩
  obtain ⟨P, hp, L, hl, hd, hdepth⟩ := descend g r Q H move (half_pos hε) (Nat.zero_le _)
  obtain ⟨K, hk, hk'⟩ := hH
  have hh : Inside H univ := ⟨K, subset_univ _, hk, hk'⟩
  obtain ⟨M, hM, hM', he⟩ := extremes hm he (hh.trans hl.global) hdepth ho hO (half_pos hε)
  refine ⟨P, hp, L.trans M, fun _ hx ↦ (hl.trans hM).fix hx, fun y ↦ ?_, he⟩
  rw [Homeomorph.trans_apply]
  exact (dist_triangle _ (L y) _).trans_lt
    ((add_lt_add (hM' (L y)) (hd y)).trans_eq (add_halves _))

assert_standard_axioms prepare_of_motion

end TopologyByExample.FixedPointIndex.Sweep.Grid
