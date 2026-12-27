/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapeTail
public import TopologyByExample.Theorems.PlaneTopology.PunctureWinding
public import TopologyByExample.Theorems.IndependentLoops
import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphConnected
import TopologyByExample.Spaces.Circle

/-!
# Independent winding numbers for escaping pairs

For each time read the difference of the windings of the sum of two consecutive
terms about zero and minus one. Only finitely many windings can be nonzero on
any loop. Every finitely supported sequence occurs. The unmodified sums also
give nonabelian quotients via the twice-punctured plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Set Filter

namespace TopologyByExample

/-- The phase of the ratio of the two displacements of the sum from the
exceptional values. -/
def escapeWinding (n : ℕ) : C(↥(quadraticFilledJuliaGraphᶜ), Circle) :=
  TwoPunctures.winding.comp (escapeSum n)

/-- A loop realising a winding at one prescribed time. -/
def escapeWindingSection (n : ℕ) : C(Circle, ↥(quadraticFilledJuliaGraphᶜ)) :=
  (escapeSumSection n).comp TwoPunctures.windingSection

/-- The coordinate reads its own section faithfully. -/
theorem leftInverse_escapeWinding (n : ℕ) :
    LeftInverse (escapeWinding n) (escapeWindingSection n) :=
  (leftInverse_escapeSum n).comp TwoPunctures.leftInverse_winding

/-- All the other coordinates see just an open semicircle. -/
theorem escapeWinding_re_pos {i j : ℕ} (h : i ≠ j) (z : Circle) :
    0 < (escapeWinding i (escapeWindingSection j z) : ℂ).re := by
  rcases h.lt_or_gt with h | h
  · exact TwoPunctures.winding_re_pos (escapeSumSection_re_pos h _)
  exact TwoPunctures.winding_re_pos_of_large (lt_norm_escapeSumSection h _)

/-- Only finitely many coordinates can leave the right semicircle on a compact set. -/
theorem eventually_escapeWinding_re_pos {K : Set ↥(quadraticFilledJuliaGraphᶜ)}
    (hk : IsCompact K) :
    ∀ᶠ n in cofinite, ∀ x ∈ K, 0 < (escapeWinding n x : ℂ).re := by
  rw [Nat.cofinite_eq_atTop]
  filter_upwards [eventually_lt_norm_escapeSum hk] with n hn
  exact fun x hx ↦ TwoPunctures.winding_re_pos_of_large (hn x hx)

/-- The winding coordinates split, in particular up to homotopy. -/
theorem escapeWinding_homotopic_id (i : ℕ) :
    ((escapeWinding i).comp (escapeWindingSection i)).Homotopic (ContinuousMap.id Circle) := by
  rw [show (escapeWinding i).comp (escapeWindingSection i) = ContinuousMap.id _ from
    ContinuousMap.ext (leftInverse_escapeWinding i)]

/-- A winding coordinate contracts on every section other than its own. -/
theorem escapeWinding_nullhomotopic (i j : ℕ) (h : i ≠ j) :
    ((escapeWinding i).comp (escapeWindingSection j)).Nullhomotopic :=
  ⟨_, circle_homotopic_const_of_re_pos _ (escapeWinding_re_pos h)⟩

/-- On any compact set all sufficiently late winding coordinates contract. -/
theorem eventually_escapeWinding_nullhomotopic (K : Set ↥(quadraticFilledJuliaGraphᶜ))
    (hk : IsCompact K) :
    ∀ᶠ i in cofinite, ((escapeWinding i).restrict K).Nullhomotopic := by
  filter_upwards [eventually_escapeWinding_re_pos hk] with i hi
  exact ⟨_, circle_homotopic_const_of_re_pos _ (fun x : K ↦ hi x x.property)⟩

/-- Every finite power of the fundamental group of the twice-punctured plane
is a quotient of the fundamental group of escaping pairs. -/
theorem escapeSum_fundamental_quotients (x : ↥(quadraticFilledJuliaGraphᶜ)) (n : ℕ) :
    ∃ q : FundamentalGroup _ x →* (Fin n → FundamentalGroup _ TwoPunctures.base), Surjective q := by
  have : PathConnectedSpace ↥(quadraticFilledJuliaGraphᶜ) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_compl_quadraticFilledJuliaGraph
  exact FundamentalSections.finite_quotients escapeSum escapeSumSection
    (fun i ↦ by
      rw [show (escapeSum i).comp (escapeSumSection i) = ContinuousMap.id _ from
        ContinuousMap.ext (leftInverse_escapeSum i)])
    (fun _ _ h ↦ ⟨_, escapeSum_homotopic_const h⟩) x TwoPunctures.base n

/-- The relative winding numbers give a quotient onto a countable direct
sum of infinite cyclic groups at every base point. -/
theorem escapeWinding_surjective (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    ∃ q : FundamentalGroup _ x →* Multiplicative (ℕ →₀ ℤ), Surjective q := by
  have : PathConnectedSpace ↥(quadraticFilledJuliaGraphᶜ) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_compl_quadraticFilledJuliaGraph
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  exact FundamentalSections.direct_sum_quotient escapeWinding escapeWindingSection
    escapeWinding_homotopic_id escapeWinding_nullhomotopic
    eventually_escapeWinding_nullhomotopic x e

end TopologyByExample
