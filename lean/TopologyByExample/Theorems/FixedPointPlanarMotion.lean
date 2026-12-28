/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSquareAvoid
import TopologyByExample.Theorems.FixedPointDisjointIsotopies
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Small planar motions avoiding a variable first coordinate

Choose disjoint squares covering the part to be moved. Within
each square treat all points of the compact set in that square.
Thus any remaining coincidence is at a stationary point outside
the prescribed part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

local notation "D" => (Fin 2 → ℝ)
variable {K L U : Set D} {b : D → ℝ}

/-- On a chosen compact part of a planar compactum with fine disjoint
square covers, change the first coordinate to miss prescribed continuous
values by an arbitrarily small isotopy. Every remaining coincidence on
the full compactum is at a point fixed throughout. -/
theorem FineSquares.avoid_part (hg : FineSquares K) (hk : IsCompact K)
    (hl : IsCompact L) (hs : L ⊆ K) (ho : IsOpen U) (hu : L ⊆ U)
    (hb : Continuous b) {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn U, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x ∈ K, H.map 1 x 0 = b x → x ∉ L ∧ ∀ t, H.map t x = x := by
  obtain ⟨r, hr, hr', S, hf, hd, hc, hw⟩ := hg.inside hk hl hs ho hu (half_pos hε)
  let := hf.fintype
  choose F hF hgood using fun p : S ↦
    (hg.mono (show K ∩ ball p.val r ⊆ K from inter_subset_left)).avoid_in_square
      (hw p p.property).2 hr inter_subset_right hb
  have hdis (i j : S) (hij : i ≠ j) : Disjoint (ball i.val r) (ball j.val r) :=
    hd i.property j.property (fun h ↦ hij (Subtype.ext h))
  obtain ⟨H, h₀, h₁⟩ := Isotopy.combine hdis hF Finset.univ
  refine ⟨H, fun t x hx ↦ ?_, fun t x ↦ ?_, fun x hx heq ↦ ?_⟩
  · exact h₀ t x fun i _ hi ↦ hx ((hw _ i.property).1 (ball_subset_closedBall hi))
  · by_cases h : ∃ i : S, x ∈ ball i.val r
    · obtain ⟨i, hi⟩ := h
      rw [h₁ i (Finset.mem_univ _) _ _ hi]
      have hi' := Isotopy.mapsTo_supportedIn (hF i) t hi
      linarith only [hr', mem_ball.mp hi, mem_ball.mp hi', dist_triangle_right ((F i).map t x) x i]
    rw [h₀ _ _ (fun i _ hi ↦ h ⟨i, hi⟩), dist_self]
    exact hε
  · have h (i : S) (hi : x ∈ ball i.val r) : False := by
      rw [h₁ i (Finset.mem_univ _) _ _ hi] at heq
      exact hgood i x ⟨hx, hi⟩ heq
    refine ⟨fun hl ↦ ?_, fun t ↦ h₀ _ _ (fun i _ ↦ h i)⟩
    obtain ⟨p, hp, hx'⟩ := hc x hl
    exact h ⟨p, hp⟩ hx'

assert_standard_axioms FineSquares.avoid_part

end TopologyByExample.FixedPointIndex
