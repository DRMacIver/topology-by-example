/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
public import TopologyByExample.Theorems.ComplexDynamics.HolomorphicCoding
import Mathlib.Algebra.Ring.CharZero

/-!
# Coding a quadratic with an escaping critical point

In a trapping domain for inverse iteration, a holomorphic square root of
the difference from the critical value supplies both inverse branches.
Neither branch folds over the other, as the critical point escapes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function

namespace TopologyByExample

variable {c : ℂ} {U : Set ℂ}

/-- The map inducing the dynamics on the filled Julia set. -/
theorem mapsTo_quadraticMap_filledJuliaSet (c : ℂ) :
    MapsTo (quadraticMap c) (filledJuliaSet c) (filledJuliaSet c) :=
  fun _ ↦ quadraticMap_mem_filledJuliaSet_iff.mpr

/-- The quadratic as a self-map of its filled Julia set. -/
noncomputable def filledJuliaMap (c : ℂ) : filledJuliaSet c → filledJuliaSet c :=
  (mapsTo_quadraticMap_filledJuliaSet c).restrict _ _ _

/-- The inverse image of the closed trap is compact and contained in the open trap. -/
theorem IsQuadraticTrap.isCompact_preimage (hU : IsQuadraticTrap c U) :
    IsCompact (quadraticMap c ⁻¹' closure U) :=
  isCompact_iff_isClosed_bounded.mpr
    ⟨isClosed_closure.preimage (differentiable_quadraticMap c).continuous,
      hU.isBounded.subset hU.backward⟩

/-- A holomorphic choice of one square root gives two inverse branches on a
trapping domain. Each point of the filled Julia set belongs to exactly one branch. -/
theorem IsQuadraticTrap.exists_branches (hU : IsQuadraticTrap c U) {s : ℂ → ℂ}
    (hs : DifferentiableOn ℂ s U) (hsq : ∀ x ∈ U, s x ^ 2 = x - c) :
    ∃ g : Bool → ℂ → ℂ, (∀ b, DifferentiableOn ℂ (g b) U) ∧
      (∀ b, LeftInvOn (quadraticMap c) (g b) U) ∧
      ∀ x ∈ filledJuliaSet c, ∃! b, g b (quadraticMap c x) = x := by
  let g := fun b : Bool ↦ if b then s else -s
  refine ⟨g, ?_, ?_, ?_⟩
  · rintro (_ | _)
    · exact hs.neg
    · exact hs
  · rintro (_ | _) x hx <;> simp [g, quadraticMap, MLC.f, hsq _ hx]
  intro x hx
  have hx₀ : x ≠ 0 := by
    rintro rfl
    exact hU.avoids (subset_closure (hU.contains (mem_mandelbrotSet_iff_self.mp hx)))
  have hn : -x ≠ x := mt CharZero.neg_eq_self_iff.mp hx₀
  have hh : s (quadraticMap c x) ^ 2 = x ^ 2 := by
    rw [hsq _ (hU.contains (mapsTo_quadraticMap_filledJuliaSet c hx))]
    exact add_sub_cancel_right _ _
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp hh with he | he
  · refine ⟨true, he, ?_⟩
    rintro (_ | _) hb
    · exact (hn ((congrArg Neg.neg he).symm.trans hb)).elim
    · rfl
  · refine ⟨false, (congrArg Neg.neg he).trans (neg_neg _), ?_⟩
    rintro (_ | _) hb
    · rfl
    · exact (hn (he.symm.trans hb)).elim

/-- A conformal chart and a square root on a trapping domain give a topological
conjugacy between the quadratic and the full two-symbol shift. -/
theorem IsQuadraticTrap.exists_conjugacy (hU : IsQuadraticTrap c U)
    {p : ℂ → ℂ} (hp : BijOn p U (ball 0 1)) (hd : DifferentiableOn ℂ p U)
    (hi : DifferentiableOn ℂ (invFunOn p U) (ball 0 1))
    {s : ℂ → ℂ} (hs : DifferentiableOn ℂ s U) (hsq : ∀ x ∈ U, s x ^ 2 = x - c) :
    ∃ e : filledJuliaSet c ≃ₜ (ℕ → Bool), ∀ x n, e (filledJuliaMap c x) n = e x (n + 1) := by
  obtain ⟨g, hg, hr, hu⟩ := hU.exists_branches hs hsq
  have hgc (b : Bool) : MapsTo (g b) U (quadraticMap c ⁻¹' closure U) := by
    intro x hx
    rw [mem_preimage, hr b hx]
    exact subset_closure hx
  have hgK (b : Bool) : MapsTo (g b) (filledJuliaSet c) (filledJuliaSet c) := by
    intro x hx
    rwa [← quadraticMap_mem_filledJuliaSet_iff, hr b (hU.contains hx)]
  obtain ⟨e, he, _⟩ := exists_homeomorph_shift_of_holomorphic_branches
    hp hd hi hU.isCompact_preimage hU.backward (isCompact_filledJuliaSet c)
    (nonempty_filledJuliaSet c) hU.contains (differentiable_quadraticMap c).continuous.continuousOn
    (mapsTo_quadraticMap_filledJuliaSet c) g hg hgc hgK (fun b _ hx ↦ hr b (hU.contains hx)) hu
  exact ⟨e, he⟩

end TopologyByExample
